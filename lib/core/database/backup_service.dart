import 'dart:convert';

import 'package:drift/drift.dart';

import '../domain/failures.dart';
import '../utils/clock.dart';
import 'app_database.dart';

class BackupSummary {
  const BackupSummary({required this.createdAt, required this.rows});
  final DateTime createdAt;
  final int rows;
}

/// Writes the whole database to JSON and restores it again.
class BackupService {
  const BackupService(this._db, this._clock);

  static const formatVersion = 1;

  /// Data of the current moment only; a restored timer would make no sense.
  static const _skipped = {'active_focus_rows'};

  final AppDatabase _db;
  final Clock _clock;

  List<TableInfo<Table, dynamic>> get _tables => [
    for (final table in _db.allTables)
      if (!_skipped.contains(table.actualTableName)) table,
  ];

  Future<String> export() => _db.transaction(() async {
    final tables = <String, List<Map<String, Object?>>>{};
    for (final table in _tables) {
      final rows = await _db.customSelect('SELECT * FROM "${table.actualTableName}"').get();
      tables[table.actualTableName] = [for (final row in rows) row.data];
    }
    return const JsonEncoder.withIndent('  ').convert({
      'app': 'vaelo',
      'format': formatVersion,
      'schema': _db.schemaVersion,
      'createdAt': _clock().toUtc().toIso8601String(),
      'tables': tables,
    });
  });

  /// Checks that [raw] is a backup this version can read.
  BackupSummary inspect(String raw) {
    final backup = _parse(raw);
    return BackupSummary(
      createdAt: backup.createdAt,
      rows: backup.tables.values.fold(0, (sum, rows) => sum + rows.length),
    );
  }

  /// Replaces everything with the content of [raw]. If anything is wrong the
  /// current data stays exactly as it was.
  Future<void> restore(String raw) async {
    final backup = _parse(raw);
    try {
      await _db.transaction(() async {
        await _db.customStatement('PRAGMA defer_foreign_keys = ON');
        await _clear();
        for (final table in _tables) {
          await _insertRows(table, backup.tables[table.actualTableName] ?? const []);
        }
        final broken = await _db.customSelect('PRAGMA foreign_key_check').get();
        if (broken.isNotEmpty) {
          throw const BackupFailure(BackupProblem.corrupted, 'broken references');
        }
        await _verifyReadable();
      });
    } on BackupFailure {
      rethrow;
    } on Object catch (error) {
      throw BackupFailure(BackupProblem.corrupted, '$error');
    }
    _db.markTablesUpdated(_db.allTables);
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

  Future<void> _clear() async {
    for (final table in _db.allTables.toList().reversed) {
      await _db.customStatement('DELETE FROM "${table.actualTableName}"');
    }
  }

  Future<void> _insertRows(
    TableInfo<Table, dynamic> table,
    List<Map<String, Object?>> rows,
  ) async {
    final columns = {for (final c in table.$columns) c.$name};
    for (final row in rows) {
      final unknown = row.keys.where((k) => !columns.contains(k));
      if (unknown.isNotEmpty) {
        throw BackupFailure(
          BackupProblem.corrupted,
          '${table.actualTableName}.${unknown.first}',
        );
      }
      final names = row.keys.toList();
      await _db.customStatement(
        'INSERT INTO "${table.actualTableName}" '
        '(${names.map((n) => '"$n"').join(', ')}) '
        'VALUES (${List.filled(names.length, '?').join(', ')})',
        [for (final name in names) row[name]],
      );
    }
  }

  /// Reads every row through the typed mappers, so values that would crash the
  /// app later are caught before the restore is committed.
  Future<void> _verifyReadable() async {
    for (final table in _tables) {
      await _db.select(table).get();
    }
    final habits = await _db.select(_db.habits).get();
    if (habits.any((habit) => habit.targetCount < 1)) {
      throw const BackupFailure(BackupProblem.corrupted, 'habits.target_count');
    }
  }

  ({DateTime createdAt, Map<String, List<Map<String, Object?>>> tables}) _parse(String raw) {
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
    final createdAt = DateTime.tryParse('${json['createdAt']}');
    if (format is! int || schema is! int || tables is! Map || createdAt == null) {
      throw const BackupFailure(BackupProblem.corrupted);
    }
    if (format > formatVersion || schema > _db.schemaVersion) {
      throw const BackupFailure(BackupProblem.newerVersion);
    }
    try {
      return (
        createdAt: createdAt,
        tables: {
          for (final MapEntry(:key, :value) in tables.entries)
            key as String: [
              for (final row in value as List<dynamic>)
                Map<String, Object?>.from(row as Map<dynamic, dynamic>),
            ],
        },
      );
    } on TypeError {
      throw const BackupFailure(BackupProblem.corrupted);
    }
  }
}
