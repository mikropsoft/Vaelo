import 'package:drift/drift.dart';

import 'app_database.dart';

/// Reads a long table whole, but only turns new and changed rows into objects.
///
/// Every change reads the lists again, although hardly a row differs. Creating
/// thousands of objects each time is what would hold up the screen.
class RowMemory<T extends Table, D> {
  RowMemory(this._db, this._table, {required String orderBy})
    : _query = 'SELECT * FROM "${_table.actualTableName}" ORDER BY $orderBy';

  final AppDatabase _db;
  final TableInfo<T, D> _table;
  final String _query;
  var _known = <int, ({List<Object?> values, D object})>{};

  Future<List<D>> load() async {
    final rows = await _db.customSelect(_query).get();
    final known = <int, ({List<Object?> values, D object})>{};
    final objects = <D>[];
    for (final QueryRow(:data) in rows) {
      final id = data['id'] as int;
      final old = _known[id];
      final entry = old != null && _same(old.values, data.values)
          ? old
          : (values: data.values.toList(growable: false), object: _table.map(data) as D);
      known[id] = entry;
      objects.add(entry.object);
    }
    _known = known;
    return objects;
  }

  static bool _same(List<Object?> old, Iterable<Object?> values) {
    var i = 0;
    for (final value in values) {
      if (old[i++] != value) return false;
    }
    return true;
  }
}
