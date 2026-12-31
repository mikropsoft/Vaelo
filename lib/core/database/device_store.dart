import 'package:drift/drift.dart';

import 'app_database.dart';

/// What only concerns this phone. It stays here when a backup is made or
/// restored.
class DeviceStore {
  const DeviceStore(this._db);

  /// Whether the phone writes the time with 24 hours, for when no screen is
  /// there to ask.
  static const use24Hour = 'device24Hour';

  final AppDatabase _db;

  Future<String?> read(String key) async {
    final row = await (_db.select(
      _db.deviceRows,
    )..where((r) => r.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> write(String key, String value) async {
    if (await read(key) == value) return;
    await _db
        .into(_db.deviceRows)
        .insertOnConflictUpdate(DeviceRowsCompanion.insert(key: key, value: value));
  }

  /// Forgets everything whose key begins with [start], but for [except].
  Future<void> forget(String start, {bool Function(String key)? except}) async {
    final rows = await (_db.select(_db.deviceRows)..where((r) => r.key.like('$start%'))).get();
    final old = [
      for (final row in rows)
        if (row.key.startsWith(start) && !(except?.call(row.key) ?? false)) row.key,
    ];
    if (old.isEmpty) return;
    await (_db.delete(_db.deviceRows)..where((r) => r.key.isIn(old))).go();
  }
}
