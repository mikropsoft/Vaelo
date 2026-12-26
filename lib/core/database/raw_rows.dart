import 'package:drift/drift.dart';

import 'app_database.dart';

/// Rows exactly as SQLite stores them, by column and by table.
typedef TableRow = Map<String, Object?>;
typedef TableRows = Map<String, List<TableRow>>;

/// Reading and writing rows without their classes, for everything that moves
/// data around without looking at it.
extension RawRows on AppDatabase {
  Future<List<TableRow>> rowsOf(String table, {String? column, Object? value}) async {
    final filter = column == null ? '' : ' WHERE "$column" = ?1';
    final rows = await customSelect(
      'SELECT * FROM "$table"$filter',
      variables: [if (column != null) Variable(value)],
    ).get();
    return [for (final row in rows) TableRow.of(row.data)];
  }

  /// All rows of [table], a few at a time, so that a long table never keeps the
  /// screen waiting.
  Future<void> eachPageOf(
    String table,
    void Function(List<TableRow> rows) read, {
    int size = 400,
  }) async {
    for (var from = 0; ; from += size) {
      final rows = await customSelect(
        'SELECT * FROM "$table" ORDER BY rowid LIMIT ?1 OFFSET ?2',
        variables: [Variable(size), Variable(from)],
      ).get();
      if (rows.isNotEmpty) read([for (final row in rows) row.data]);
      if (rows.length < size) return;
    }
  }

  Future<void> insertRow(String table, TableRow row) => customStatement(
    'INSERT INTO "$table" (${row.keys.map((n) => '"$n"').join(', ')}) '
    'VALUES (${List.filled(row.length, '?').join(', ')})',
    row.values.toList(),
  );
}
