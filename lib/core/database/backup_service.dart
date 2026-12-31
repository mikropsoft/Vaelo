import 'dart:convert';
import 'dart:isolate';

import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../domain/backup_part.dart';
import '../domain/day.dart';
import '../domain/failures.dart';
import '../domain/trash.dart';
import '../utils/clock.dart';
import '../utils/error_log.dart';
import '../utils/packing.dart';
import 'app_database.dart';
import 'backup_writer.dart';
import 'foreign_keys.dart';
import 'merge_backup.dart';
import 'migrations.dart';
import 'raw_rows.dart';

/// What a backup holds, read once and brought to the current schema.
class BackupContent {
  const BackupContent._(this._createdAt, this._sequences, this._tables);

  final DateTime _createdAt;
  final Map<String, int> _sequences;
  final TableRows _tables;

  Day get day => Day.of(_createdAt.toLocal());
  int get rows => _tables.values.fold(0, (sum, rows) => sum + rows.length);

  /// How many things of [part] there are.
  int count(BackupPart part) => _tables[mainTables[part]]?.length ?? 0;
}

/// Writes the whole database to JSON and restores it again.
class BackupService {
  const BackupService(this._db, this._clock);

  static const formatVersion = 1;

  /// Things of this moment and this device: a restored timer would make no
  /// sense, and a copy must not contain older copies.
  static const _skipped = {'active_focus_rows', 'safety_copies', 'device_rows'};

  final AppDatabase _db;
  final Clock _clock;

  List<TableInfo<Table, dynamic>> get _tables => [
    for (final table in _db.allTables)
      if (!_skipped.contains(table.actualTableName)) table,
  ];

  /// Everything as a file, written piece by piece between the answers of the
  /// database, so that the screen stays smooth.
  Future<BackupFile> export({bool packed = false}) async {
    final file = BackupWriter(packed: packed);
    try {
      await _db.transaction(() => _write(file));
      return await file.close();
    } on Object {
      file.cancel();
      rethrow;
    }
  }

  Future<void> _write(BackupWriter file) async {
    final sequences = await _db.rowsOf('sqlite_sequence');
    final head = jsonEncode({
      'app': 'vaelo',
      'format': formatVersion,
      'schema': _db.schemaVersion,
      'createdAt': _clock().toUtc().toIso8601String(),
      'sequences': {for (final row in sequences) row['name']! as String: row['seq']},
    });
    await file.add('${head.substring(0, head.length - 1)},"tables":{', counts: false);
    var separator = '';
    for (final table in _tables) {
      final name = table.actualTableName;
      await file.add('$separator\n"$name":[');
      separator = '';
      String? aside;
      await _db.eachPageOf(name, size: _pageOf(table), (rows) async {
        final text = StringBuffer();
        for (final row in rows) {
          final line = jsonEncode(jsonRow(row));
          if (table == _db.settingRows && row['key'] == _lastBackup) {
            aside = line;
            continue;
          }
          text.write('$separator\n$line');
          separator = ',';
        }
        await file.add('$text');
      });
      // At the end, so that the rest is the same with and without it.
      if (aside case final line?) await file.add('$separator\n$line', counts: false);
      await file.add(']');
      separator = ',';
    }
    await file.add('}}');
  }

  /// Making a backup changes this, which is no reason for the next one.
  static const _lastBackup = 'lastBackup';

  /// How many rows are handled between two frames.
  int _pageOf(TableInfo<Table, dynamic> table) => _holdsPhotos(table) ? 8 : 400;

  bool _holdsPhotos(TableInfo<Table, dynamic> table) =>
      table == _db.notePhotos || table == _db.entryPhotos;

  /// Checks that [bytes] are a backup this version can read, and reads it.
  static Future<BackupContent> read(Uint8List bytes) =>
      _aside(bytes.length, () => _parse(bytes));

  static Future<BackupContent> _unpack(Uint8List packed) =>
      _aside(packed.length * _packedBy, () => _parse(unpack(packed)));

  /// Large ones would hold up the screen, small ones are not worth the way.
  static Future<T> _aside<T>(int size, T Function() work) async =>
      size < _large ? work() : await Isolate.run(work);

  static const _large = 512 * 1024;

  /// How much smaller a copy without photos usually gets.
  static const _packedBy = 8;

  /// What there would be with only the chosen [parts] of [backup].
  Future<BackupContent> merge(BackupContent backup, Set<BackupPart> parts) async {
    final now = await read((await export()).bytes);
    final keys = await ForeignKeys.of(_db).all();
    final rows = mergeRows(now._tables, backup._tables, parts: parts, keys: keys);
    return BackupContent._(backup._createdAt, {...backup._sequences, ...now._sequences}, rows);
  }

  /// Replaces everything with [backup] and keeps a safety copy of what was
  /// there. If anything is wrong the current data stays exactly as it was. The
  /// app lock and what belongs to it never get weaker than they are.
  Future<void> replaceWith(BackupContent backup, {bool keepCopy = true}) async {
    final before = keepCopy ? await _db.select(_db.settingRows).get() : const <Object>[];
    final copy = before.isEmpty ? null : (await export(packed: true)).bytes;
    try {
      await _db.transaction(() async {
        await _db.customStatement('PRAGMA defer_foreign_keys = ON');
        final protection = await _protection();
        await _clear(const {'safety_copies', 'device_rows'});
        for (final table in _tables) {
          await _insertRows(table, backup._tables[table.actualTableName] ?? const []);
        }
        for (final MapEntry(key: table, value: last) in backup._sequences.entries) {
          await _raiseSequence(table, last);
        }
        final broken = await _db.customSelect('PRAGMA foreign_key_check').get();
        if (broken.isNotEmpty) {
          throw const BackupFailure(BackupProblem.corrupted, 'broken references');
        }
        await _verifyReadable();
        for (final MapEntry(:key, :value) in protection.entries) {
          await _db
              .into(_db.settingRows)
              .insertOnConflictUpdate(SettingRowsCompanion.insert(key: key, value: value));
        }
        if (copy != null) await _keepCopy(copy);
      });
    } on BackupFailure {
      rethrow;
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'replacing the data');
      throw BackupFailure(BackupProblem.corrupted, '$error');
    }
    _db.markTablesUpdated(_db.allTables);
  }

  /// The settings of this phone that a backup must not loosen.
  Future<Map<String, String>> _protection() async {
    final settings = {
      for (final row in await _db.select(_db.settingRows).get()) row.key: row.value,
    };
    return {
      if (settings['appLock'] == 'true') ...{
        'appLock': 'true',
        'lockAfterSeconds': ?settings['lockAfterSeconds'],
        'hideButtons': ?settings['hideButtons'],
      },
      if (settings['hideContent'] == 'true') 'hideContent': 'true',
      if ((settings['hideTitles'] ?? settings['appLock']) == 'true') 'hideTitles': 'true',
    };
  }

  /// When the data was replaced by a backup, as long as that can be undone.
  Stream<DateTime?> watchSafetyCopy() => _db.observe([_db.safetyCopies], () async {
    final row = await _db
        .customSelect('SELECT created_at FROM safety_copies', readsFrom: {_db.safetyCopies})
        .getSingleOrNull();
    return row?.read<DateTime>('created_at');
  });

  /// Takes back the last restore. What it brought becomes the new safety copy.
  Future<void> undoRestore() async {
    final copy = await _db.select(_db.safetyCopies).getSingleOrNull();
    if (copy == null) return;
    await replaceWith(await _unpack(copy.content));
  }

  /// The safety copy is kept as long as things in the trash.
  Future<void> dropOldSafetyCopy() {
    final limit = _clock().toUtc().subtract(const Duration(days: TrashItem.keepDays));
    return (_db.delete(
      _db.safetyCopies,
    )..where((c) => c.createdAt.isSmallerThanValue(limit))).go();
  }

  Future<void> _keepCopy(Uint8List packed) async {
    await _db.delete(_db.safetyCopies).go();
    await _db
        .into(_db.safetyCopies)
        .insert(SafetyCopiesCompanion.insert(createdAt: _clock().toUtc(), content: packed));
  }

  /// Numbers of deleted rows are never given out again, also after a restore.
  /// The trash and the XP history rely on that.
  Future<void> _raiseSequence(String table, int last) async {
    await _db.customStatement(
      'INSERT INTO sqlite_sequence (name, seq) SELECT ?1, 0 '
      'WHERE NOT EXISTS (SELECT 1 FROM sqlite_sequence WHERE name = ?1)',
      [table],
    );
    await _db.customStatement('UPDATE sqlite_sequence SET seq = max(seq, ?2) WHERE name = ?1', [
      table,
      last,
    ]);
  }

  /// Deletes everything, including settings, and starts over.
  Future<void> eraseAll() async {
    await _db.transaction(() async {
      await _db.customStatement('PRAGMA defer_foreign_keys = ON');
      await _clear();
      await _db.insertDefaultCategories();
    });
    _db.markTablesUpdated(_db.allTables);
  }

  Future<void> _clear([Set<String> kept = const {}]) async {
    for (final table in _db.allTables.toList().reversed) {
      if (kept.contains(table.actualTableName)) continue;
      await _db.customStatement('DELETE FROM "${table.actualTableName}"');
    }
  }

  Future<void> _insertRows(TableInfo<Table, dynamic> table, List<TableRow> rows) async {
    final columns = {for (final c in table.$columns) c.$name};
    for (final row in rows) {
      final unknown = row.keys.where((k) => !columns.contains(k));
      if (unknown.isNotEmpty) {
        throw BackupFailure(
          BackupProblem.corrupted,
          '${table.actualTableName}.${unknown.first}',
        );
      }
    }
    for (final some in rows.slices(_pageOf(table))) {
      await _db.insertRows(table.actualTableName, some);
    }
  }

  /// Reads every row through the typed mappers, so values that would crash the
  /// app later are caught before the restore is committed.
  Future<void> _verifyReadable() async {
    for (final table in _tables) {
      if (_holdsPhotos(table)) continue;
      for (var from = 0, read = _pageOf(table); read == _pageOf(table); from += read) {
        read = (await (_db.select(table)..limit(_pageOf(table), offset: from)).get()).length;
      }
    }
    for (final table in _tables.where(_holdsPhotos)) {
      final name = table.actualTableName;
      final broken = await _db
          .customSelect(
            "SELECT 1 FROM \"$name\" WHERE typeof(content) != 'blob' "
            'OR length(content) = 0 OR width < 1 OR height < 1 LIMIT 1',
          )
          .get();
      if (broken.isNotEmpty) throw BackupFailure(BackupProblem.corrupted, name);
    }
    final habits = await _db.select(_db.habits).get();
    if (habits.any((habit) => habit.targetCount < 1)) {
      throw const BackupFailure(BackupProblem.corrupted, 'habits.target_count');
    }
    final subscriptions = await _db.select(_db.subscriptions).get();
    if (subscriptions.any((sub) => sub.interval < 1)) {
      throw const BackupFailure(BackupProblem.corrupted, 'subscriptions.interval');
    }
  }

  static final _json = const Utf8Decoder().fuse(const JsonDecoder());

  static BackupContent _parse(Uint8List bytes) {
    final Object? json;
    try {
      json = _json.convert(bytes);
    } on FormatException {
      throw const BackupFailure(BackupProblem.notJson);
    }
    if (json is! Map<String, dynamic> || json['app'] != 'vaelo') {
      throw const BackupFailure(BackupProblem.notVaelo);
    }
    final format = json['format'];
    final schema = json['schema'];
    final tables = json['tables'];
    final sequences = json['sequences'] ?? const <String, dynamic>{};
    final createdAt = DateTime.tryParse('${json['createdAt']}');
    if (format is! int ||
        schema is! int ||
        schema < 1 ||
        tables is! Map ||
        sequences is! Map ||
        createdAt == null) {
      throw const BackupFailure(BackupProblem.corrupted);
    }
    if (format > formatVersion || schema > AppDatabase.currentSchema) {
      throw const BackupFailure(BackupProblem.newerVersion);
    }
    try {
      final rows = {
        for (final MapEntry(:key, :value) in tables.entries)
          key as String: [
            for (final row in value as List<dynamic>)
              TableRow.from(row as Map<dynamic, dynamic>),
          ],
      };
      upgradeRows(rows, from: schema);
      return BackupContent._(createdAt, Map<String, int>.from(sequences), rows);
    } on TypeError {
      throw const BackupFailure(BackupProblem.corrupted);
    }
  }
}
