import 'app_database.dart';

typedef ForeignKey = ({String column, String parent, bool cascades});

/// Who points at whom. It cannot change while the app runs, so every table is
/// only asked once.
class ForeignKeys {
  ForeignKeys._(this._db);

  factory ForeignKeys.of(AppDatabase db) => _known[db] ??= ForeignKeys._(db);

  static final _known = Expando<ForeignKeys>();

  final AppDatabase _db;
  final _tables = <String, List<ForeignKey>>{};

  Future<List<ForeignKey>> from(String table) async => _tables[table] ??= [
    for (final row in await _db.customSelect('PRAGMA foreign_key_list("$table")').get())
      (
        column: row.read<String>('from'),
        parent: row.read<String>('table'),
        cascades: row.read<String>('on_delete') == 'CASCADE',
      ),
  ];

  Future<Map<String, List<ForeignKey>>> all() async => {
    for (final table in _db.allTables) table.actualTableName: await from(table.actualTableName),
  };
}
