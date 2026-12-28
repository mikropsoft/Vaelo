import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:isolate';

import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../domain/day.dart';
import '../domain/failures.dart';
import '../domain/trash.dart';
import '../utils/clock.dart';
import 'app_database.dart';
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
}

/// Writes the whole database to JSON and restores it again.
class BackupService {
  const BackupService(this._db, this._clock);

  static const formatVersion = 1;

  /// Things of this moment and this device: a restored timer would make no
  /// sense, and a copy must not contain older copies.
  static const _skipped = {'active_focus_rows', 'safety_copies'};

  final AppDatabase _db;
  final Clock _clock;

  List<TableInfo<Table, dynamic>> get _tables => [
    for (final table in _db.allTables)
      if (!_skipped.contains(table.actualTableName)) table,
  ];

  /// The text is put together piece by piece, between the answers of the
  /// database. Years of data make many megabytes, and the screen stays smooth.
  Future<String> export() => _db.transaction(() async {
    final sequences = await _db.rowsOf('sqlite_sequence');
    final head = jsonEncode({
      'app': 'vaelo',
      'format': formatVersion,
      'schema': _db.schemaVersion,
      'createdAt': _clock().toUtc().toIso8601String(),
      'sequences': {for (final row in sequences) row['name']! as String: row['seq']},
    });
    final text = StringBuffer(head.substring(0, head.length - 1))..write(',"tables":{');
    var separator = '';
    for (final table in _tables) {
      text.write('$separator\n"${table.actualTableName}":[');
      separator = '';
      await _db.eachPageOf(table.actualTableName, size: _pageOf(table), (rows) {
        for (final row in rows) {
          text.write('$separator\n${jsonEncode(jsonRow(row))}');
          separator = ',';
        }
      });
      text.write(']');
      separator = ',';
    }
    text.write('}}');
    return text.toString();
  });

  /// How many rows are handled between two frames.
  int _pageOf(TableInfo<Table, dynamic> table) => table == _db.notePhotos ? 8 : 400;

  /// Checks that [raw] is a backup this version can read, and reads it.
  static Future<BackupContent> read(String raw) => _aside(raw.length, () => _parse(raw));

  /// The same for a file as it was saved.
  static Future<BackupContent> readFile(Uint8List bytes) =>
      _aside(bytes.length, () => _parse(_decode(bytes)));

  static Future<BackupContent> _unpack(Uint8List packed) =>
      _aside(packed.length * _packedBy, () => _parse(_decode(gzip.decode(packed))));

  /// Large ones would hold up the screen, small ones are not worth the way.
  static Future<T> _aside<T>(int size, T Function() work) async =>
      size < _large ? work() : await Isolate.run(work);

  static const _large = 512 * 1024;

  /// How much smaller a copy without photos usually gets.
  static const _packedBy = 8;

  Future<void> restore(String raw, {bool keepCopy = true}) async =>
      replaceWith(await read(raw), keepCopy: keepCopy);

  /// Replaces everything with [backup] and keeps a safety copy of what was
  /// there. If anything is wrong the current data stays exactly as it was. The
  /// app lock and what belongs to it never get weaker than they are.
  Future<void> replaceWith(BackupContent backup, {bool keepCopy = true}) async {
    final before = keepCopy ? await _db.select(_db.settingRows).get() : const <Object>[];
    final copy = before.isEmpty ? null : await _pack(await export());
    try {
      await _db.transaction(() async {
        await _db.customStatement('PRAGMA defer_foreign_keys = ON');
        final protection = await _protection();
        await _clear();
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
    } on Object catch (error) {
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

  static Future<Uint8List> _pack(String json) =>
      _aside(json.length, () => Uint8List.fromList(gzip.encode(utf8.encode(json))));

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
      await _db.delete(_db.safetyCopies).go();
      await _clear();
      await _db.insertDefaultCategories();
    });
    _db.markTablesUpdated(_db.allTables);
  }

  Future<void> _clear() async {
    for (final table in _db.allTables.toList().reversed) {
      if (table == _db.safetyCopies) continue;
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
      if (table == _db.notePhotos) continue;
      for (var from = 0, read = _pageOf(table); read == _pageOf(table); from += read) {
        read = (await (_db.select(table)..limit(_pageOf(table), offset: from)).get()).length;
      }
    }
    final photo = await _db
        .customSelect(
          "SELECT 1 FROM note_photos WHERE typeof(content) != 'blob' "
          'OR length(content) = 0 OR width < 1 OR height < 1 LIMIT 1',
        )
        .get();
    if (photo.isNotEmpty) throw const BackupFailure(BackupProblem.corrupted, 'note_photos');
    final habits = await _db.select(_db.habits).get();
    if (habits.any((habit) => habit.targetCount < 1)) {
      throw const BackupFailure(BackupProblem.corrupted, 'habits.target_count');
    }
  }

  static String _decode(List<int> bytes) {
    try {
      return utf8.decode(bytes);
    } on FormatException {
      throw const BackupFailure(BackupProblem.notJson);
    }
  }

  static BackupContent _parse(String raw) {
    final Object? json;
    try {
      json = jsonDecode(raw);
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
