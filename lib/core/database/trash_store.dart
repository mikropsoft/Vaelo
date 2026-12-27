import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/isolate.dart' show DriftRemoteException;
import 'package:sqlite3/common.dart' show SqliteException;

import '../domain/day.dart';
import '../domain/failures.dart';
import '../domain/trash.dart';
import '../utils/clock.dart';
import 'app_database.dart';
import 'migrations.dart';
import 'raw_rows.dart';
import 'tag_store.dart';

/// Moves things into the trash together with everything that belongs to them,
/// and back. It follows the foreign keys, so new tables are covered as well.
class TrashStore implements TrashRepository {
  TrashStore(this._db, this._clock) : _tags = TagStore(_db);

  static const _tables = {
    TrashKind.task: 'tasks',
    TrashKind.habit: 'habits',
    TrashKind.goal: 'goals',
    TrashKind.note: 'notes',
    TrashKind.event: 'calendar_events',
    TrashKind.entry: 'ledger_entries',
    TrashKind.subscription: 'subscriptions',
    TrashKind.journal: 'journal_entries',
    TrashKind.focus: 'focus_sessions',
    TrashKind.intention: 'weekly_intentions',
    TrashKind.category: 'categories',
    TrashKind.account: 'accounts',
    TrashKind.transfer: 'transfers',
  };

  /// Tags are kept by name, since unused ones disappear.
  static const _tagLinks = {'task_tags', 'note_tags'};

  final AppDatabase _db;
  final Clock _clock;
  final TagStore _tags;
  late final _keys = _ForeignKeys._known[_db] ??= _ForeignKeys(_db);

  @override
  Stream<List<TrashItem>> watchAll() => _db.observe([
    _db.trashItems,
  ], (_db.select(_db.trashItems)..orderBy([(t) => OrderingTerm.desc(t.id)])).get);

  /// Deletes one thing and returns its place in the trash, or null if it was
  /// already gone. [xpKey] names the XP that goes with it.
  Future<int?> discard(TrashKind kind, int id, {required String title, String? xpKey}) =>
      _db.transaction(() async {
        final table = _tables[kind]!;
        final own = await _db.rowsOf(table, column: 'id', value: id);
        if (own.isEmpty) return null;
        final tables = <String, List<TableRow>>{};
        final links = <TableRow>[];
        await _collect(table, own, tables, links);
        if (xpKey != null) {
          tables['xp_events'] = await _db.rowsOf('xp_events', column: 'key', value: xpKey);
          await (_db.delete(_db.xpEvents)..where((e) => e.key.equals(xpKey))).go();
        }
        final item = await _db
            .into(_db.trashItems)
            .insert(
              TrashItemsCompanion.insert(
                kind: kind,
                title: title,
                content: jsonEncode({
                  'id': id,
                  'tables': {
                    for (final MapEntry(:key, :value) in tables.entries)
                      key: value.map(jsonRow).toList(),
                  },
                  'links': links,
                  'tags': await _tagNames(kind, id),
                }),
                schema: AppDatabase.currentSchema,
                deletedAt: _clock().toUtc(),
              ),
            );
        await _db.customStatement('DELETE FROM "$table" WHERE id = ?', [id]);
        await _tags.prune();
        _announce();
        return item;
      });

  @override
  Future<void> restore(int id) async {
    final item = await (_db.select(
      _db.trashItems,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (item == null) return;
    try {
      await _db.transaction(() async {
        final content = jsonDecode(item.content) as Map<String, dynamic>;
        if (item.kind == TrashKind.eventDate) {
          await _restoreDate(EventCut.fromJson(content));
          return _remove(id);
        }
        final tables = {
          for (final MapEntry(:key, :value)
              in (content['tables'] as Map<String, dynamic>).entries)
            key: [
              for (final row in value as List<dynamic>)
                TableRow.of(row as Map<String, dynamic>),
            ],
        };
        upgradeRows(tables, from: item.schema);
        for (final table in _db.allTables) {
          final rows = tables[table.actualTableName];
          if (rows == null) continue;
          for (final row in rows) {
            await _forgetLostParents(table.actualTableName, row);
          }
          await _db.insertRows(table.actualTableName, rows);
        }
        for (final link in content['links'] as List<dynamic>) {
          final {'table': table, 'column': column, 'id': row, 'to': to} =
              link as Map<String, dynamic>;
          await _db.customStatement(
            'UPDATE "$table" SET "$column" = ? WHERE id = ? AND "$column" IS NULL',
            [to, row],
          );
        }
        final own = content['id'] as int;
        final tags = [for (final tag in content['tags'] as List<dynamic>) tag as String];
        if (item.kind == TrashKind.task) await _tags.setTaskTags(own, tags);
        if (item.kind == TrashKind.note) await _tags.setNoteTags(own, tags);
        await _remove(id);
      });
    } on RestoreConflict {
      rethrow;
    } on Object catch (error) {
      throw _isConflict(error) ? RestoreConflict(item.kind) : error;
    }
    _announce();
  }

  /// Keeps what was cut out of the repeating event [title] and returns its
  /// place in the trash.
  Future<int> discardDate(EventCut cut, {required String title}) => _db
      .into(_db.trashItems)
      .insert(
        TrashItemsCompanion.insert(
          kind: TrashKind.eventDate,
          title: title,
          content: jsonEncode(cut.toJson()),
          schema: AppDatabase.currentSchema,
          deletedAt: _clock().toUtc(),
        ),
      );

  /// The dates of an event have moved, and those in the trash go along.
  Future<void> moveDates(int event, Day Function(Day day) place) async {
    final items = await (_db.select(
      _db.trashItems,
    )..where((t) => t.kind.equalsValue(TrashKind.eventDate))).get();
    for (final item in items) {
      final cut = EventCut.fromJson(jsonDecode(item.content) as Map<String, dynamic>);
      if (cut.event != event) continue;
      await (_db.update(_db.trashItems)..where((t) => t.id.equals(item.id))).write(
        TrashItemsCompanion(content: Value(jsonEncode(cut.movedTo(place(cut.day)).toJson()))),
      );
    }
  }

  Future<void> _restoreDate(EventCut cut) async {
    final event = await (_db.select(
      _db.calendarEvents,
    )..where((e) => e.id.equals(cut.event))).getSingleOrNull();
    // The event may have been deleted as well, or may not repeat any more.
    if (event == null || !event.repeats) throw const RestoreConflict(TrashKind.eventDate);
    await (_db.update(_db.calendarEvents)..where((e) => e.id.equals(cut.event))).write(
      cut.following
          ? CalendarEventsCompanion(untilDay: Value(cut.until))
          : CalendarEventsCompanion(
              skippedDays: Value(event.skippedDays.where((day) => day != cut.day).toSet()),
            ),
    );
  }

  @override
  Future<void> empty() => _db.delete(_db.trashItems).go();

  @override
  Future<void> dropOld() {
    final limit = _clock().toUtc().subtract(const Duration(days: TrashItem.keepDays));
    return (_db.delete(
      _db.trashItems,
    )..where((t) => t.deletedAt.isSmallerThanValue(limit))).go();
  }

  Future<void> _remove(int id) =>
      (_db.delete(_db.trashItems)..where((t) => t.id.equals(id))).go();

  void _announce() => _db.markTablesUpdated(_db.allTables);

  /// Adds [rows] of [table], everything that would be deleted with them, and
  /// notes who only points at them.
  Future<void> _collect(
    String table,
    List<TableRow> rows,
    TableRows into,
    List<TableRow> links,
  ) async {
    into.putIfAbsent(table, () => []).addAll(rows);
    for (final other in _db.allTables) {
      final name = other.actualTableName;
      if (_tagLinks.contains(name)) continue;
      for (final key in await _keys.of(name)) {
        if (key.parent != table) continue;
        for (final row in rows) {
          final found = await _db.rowsOf(name, column: key.column, value: row['id']);
          if (found.isEmpty) continue;
          if (key.cascades) {
            await _collect(name, found, into, links);
          } else {
            links.addAll([
              for (final child in found)
                {'table': name, 'column': key.column, 'id': child['id'], 'to': row['id']},
            ]);
          }
        }
      }
    }
  }

  /// A category or goal may have been deleted in the meantime.
  Future<void> _forgetLostParents(String table, TableRow row) async {
    for (final key in await _keys.of(table)) {
      final parent = row[key.column];
      if (key.cascades || parent == null) continue;
      final found = await _db.rowsOf(key.parent, column: 'id', value: parent);
      if (found.isEmpty) row[key.column] = null;
    }
  }

  Future<List<String>> _tagNames(TrashKind kind, int id) async {
    final (table, column) = switch (kind) {
      TrashKind.task => ('task_tags', 'task_id'),
      TrashKind.note => ('note_tags', 'note_id'),
      _ => (null, null),
    };
    if (table == null) return const [];
    final rows = await _db
        .customSelect(
          'SELECT name FROM tags JOIN "$table" ON tag_id = tags.id WHERE "$column" = ?',
          variables: [Variable(id)],
        )
        .get();
    return [for (final row in rows) row.read<String>('name')];
  }

  /// Whether something new took the only place there is, such as a second
  /// journal entry for the same day.
  static bool _isConflict(Object error) => switch (error) {
    SqliteException(:final resultCode) => resultCode == 19,
    DriftRemoteException(:final remoteCause) => _isConflict(remoteCause),
    DriftWrappedException(:final cause?) => _isConflict(cause),
    _ => false,
  };
}

typedef _ForeignKey = ({String column, String parent, bool cascades});

/// Who points at whom. It cannot change while the app runs, so every table is
/// only asked once.
class _ForeignKeys {
  _ForeignKeys(this._db);

  static final _known = Expando<_ForeignKeys>();

  final AppDatabase _db;
  final _tables = <String, List<_ForeignKey>>{};

  Future<List<_ForeignKey>> of(String table) async => _tables[table] ??= [
    for (final row in await _db.customSelect('PRAGMA foreign_key_list("$table")').get())
      (
        column: row.read<String>('from'),
        parent: row.read<String>('table'),
        cascades: row.read<String>('on_delete') == 'CASCADE',
      ),
  ];
}
