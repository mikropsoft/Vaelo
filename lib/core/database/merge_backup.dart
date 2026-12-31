import 'dart:math' as math;

import '../domain/backup_part.dart';
import 'foreign_keys.dart';
import 'raw_rows.dart';

const _parts = {
  'tasks': BackupPart.tasks,
  'subtasks': BackupPart.tasks,
  'postponements': BackupPart.tasks,
  'task_tags': BackupPart.tasks,
  'habits': BackupPart.habits,
  'habit_logs': BackupPart.habits,
  'habit_changes': BackupPart.habits,
  'habit_pauses': BackupPart.habits,
  'goals': BackupPart.goals,
  'milestones': BackupPart.goals,
  'goal_values': BackupPart.goals,
  'notes': BackupPart.notes,
  'note_checks': BackupPart.notes,
  'note_photos': BackupPart.notes,
  'note_tags': BackupPart.notes,
  'calendar_events': BackupPart.calendar,
  'accounts': BackupPart.money,
  'transfers': BackupPart.money,
  'subscriptions': BackupPart.money,
  'ledger_entries': BackupPart.money,
  'entry_parts': BackupPart.money,
  'entry_photos': BackupPart.money,
  'category_rules': BackupPart.money,
  'budgets': BackupPart.money,
  'journal_entries': BackupPart.journal,
  'journal_answers': BackupPart.journal,
  'journal_questions': BackupPart.journal,
  'own_answers': BackupPart.journal,
  'weekly_reviews': BackupPart.journal,
  'weekly_intentions': BackupPart.journal,
  'focus_sessions': BackupPart.focus,
  'setting_rows': BackupPart.settings,
};

const _modules = {
  'task': BackupPart.tasks,
  'habit': BackupPart.habits,
  'goal': BackupPart.goals,
  'note': BackupPart.notes,
  'expense': BackupPart.money,
  'income': BackupPart.money,
};

const _awards = {
  'task': BackupPart.tasks,
  'habit': BackupPart.habits,
  'goal': BackupPart.goals,
  'milestone': BackupPart.goals,
  'journal': BackupPart.journal,
  'review': BackupPart.journal,
  'focus': BackupPart.focus,
};

/// The part [row] belongs to, or null for what stays as it is: badges and the
/// trash. Tags have a rule of their own.
BackupPart? partOf(String table, TableRow row) => switch (table) {
  'categories' => _modules[row['module']],
  'xp_events' => _awards[row['source']],
  'sample_marks' => _parts[row['source']],
  _ => _parts[table],
};

/// The table that holds the things themselves, for telling how many there are.
const mainTables = {
  BackupPart.tasks: 'tasks',
  BackupPart.habits: 'habits',
  BackupPart.goals: 'goals',
  BackupPart.notes: 'notes',
  BackupPart.calendar: 'calendar_events',
  BackupPart.money: 'ledger_entries',
  BackupPart.journal: 'journal_entries',
  BackupPart.focus: 'focus_sessions',
};

/// [now] with the chosen [parts] from [then]. Both come from the same app most
/// of the time, but not always, so a number alone does not say that two rows
/// are the same thing.
TableRows mergeRows(
  TableRows now,
  TableRows then, {
  required Set<BackupPart> parts,
  required Map<String, List<ForeignKey>> keys,
}) => _Merge(now, then, parts, keys).run();

class _Merge {
  _Merge(this.now, this.then, this.parts, this.keys);

  final TableRows now;
  final TableRows then;
  final Set<BackupPart> parts;
  final Map<String, List<ForeignKey>> keys;

  final _kept = <String, List<TableRow>>{};
  final _new = <String, List<TableRow>>{};

  /// New numbers for rows whose old one is taken.
  final _moved = <String, Map<Object?, int>>{};
  late final _ofNow = _byId(now);
  late final _ofThen = _byId(then);

  TableRows run() {
    for (final table in {...now.keys, ...then.keys}) {
      if (table == 'tags') continue;
      bool chosen(TableRow row) => parts.contains(partOf(table, row));
      _kept[table] = [
        for (final row in now[table] ?? const <TableRow>[])
          if (!chosen(row)) {...row},
      ];
      _new[table] = [
        for (final row in then[table] ?? const <TableRow>[])
          if (chosen(row)) {...row},
      ];
    }
    _addTags();
    _kept.keys.forEach(_renumber);
    _new.forEach((table, rows) => _connect(table, rows, own: _ofThen, mine: _new));
    _kept.forEach((table, rows) => _connect(table, rows, own: _ofNow, mine: _kept));
    return {
      for (final table in _kept.keys) table: [..._kept[table]!, ..._new[table]!],
    };
  }

  static Map<String, Map<Object?, TableRow>> _byId(TableRows tables) => {
    for (final MapEntry(key: table, value: rows) in tables.entries)
      table: {for (final row in rows) row['id']: row},
  };

  /// Tags are the same if they have the same name.
  void _addTags() {
    final links = {'task_tags', 'note_tags'};
    final tags = [
      for (final tag in now['tags'] ?? const <TableRow>[]) {...tag},
    ];
    final known = {for (final tag in tags) tag['name']: tag['id']};
    var last = _highest([...tags, ...?then['tags']]);
    final names = {
      for (final tag in then['tags'] ?? const <TableRow>[]) tag['id']: tag['name'],
    };
    for (final row in links.expand((table) => _new[table] ?? const <TableRow>[])) {
      final name = names[row['tag_id']];
      row['tag_id'] = known[name] ??= () {
        tags.add({'id': ++last, 'name': name});
        return last;
      }();
    }
    final used = {
      for (final table in links)
        for (final row in [...?_kept[table], ...?_new[table]]) row['tag_id'],
    };
    _kept['tags'] = [
      for (final tag in tags)
        if (used.contains(tag['id'])) tag,
    ];
    _new['tags'] = [];
  }

  static int _highest(Iterable<TableRow> rows) =>
      rows.fold(0, (most, row) => math.max(most, row['id'] as int? ?? 0));

  void _renumber(String table) {
    final taken = {for (final row in _kept[table]!) row['id']};
    if (taken.contains(null)) return;
    var last = _highest([..._kept[table]!, ..._new[table]!]);
    for (final row in _new[table]!) {
      if (!taken.contains(row['id'])) continue;
      (_moved[table] ??= {})[row['id']] = ++last;
      row['id'] = last;
    }
  }

  /// Lets every reference of [rows] point at the same thing as before. If that
  /// is not there any more, the reference goes, and with it a row that is
  /// nothing without it.
  void _connect(
    String table,
    List<TableRow> rows, {
    required Map<String, Map<Object?, TableRow>> own,
    required TableRows mine,
  }) {
    for (final key in keys[table] ?? const <ForeignKey>[]) {
      if (key.parent == 'tags') continue;
      final together = {for (final row in mine[key.parent] ?? const <TableRow>[]) row['id']};
      final others = identical(own, _ofThen) ? _kept[key.parent] : _new[key.parent];
      final strangers = {for (final row in others ?? const <TableRow>[]) row['id']: row};
      final moved = identical(own, _ofThen) ? _moved[key.parent] : null;
      rows.removeWhere((row) {
        final id = row[key.column];
        if (id == null) return false;
        final target = moved?[id] ?? id;
        if (together.contains(target)) {
          row[key.column] = target;
          return false;
        }
        final before = own[key.parent]?[id];
        final after = strangers[id];
        final same =
            before != null &&
            after != null &&
            before['created_at'] != null &&
            before['created_at'] == after['created_at'];
        if (same) return false;
        row[key.column] = null;
        return key.cascades;
      });
    }
  }
}
