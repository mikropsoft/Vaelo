import '../../../core/database/app_database.dart';
import '../domain/app_settings.dart';

class DriftSettingsRepository implements SettingsRepository {
  const DriftSettingsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<AppSettings> watch() => _db.observe([_db.settingRows], load);

  @override
  Future<AppSettings> load() async {
    final rows = await _db.select(_db.settingRows).get();
    return AppSettings({for (final row in rows) row.key: row.value});
  }

  @override
  Future<void> save(AppSettings settings) => _db.transaction(() async {
    final before = (await load()).rows;
    final changed = [
      for (final MapEntry(:key, :value) in settings.rows.entries)
        if (before[key] != value) SettingRowsCompanion.insert(key: key, value: value),
    ];
    if (changed.isEmpty) return;
    await _db.batch((b) => b.insertAllOnConflictUpdate(_db.settingRows, changed));
  });
}
