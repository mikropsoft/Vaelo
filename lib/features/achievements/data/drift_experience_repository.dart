import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/row_memory.dart';
import '../../../core/domain/day.dart';
import '../../../core/utils/clock.dart';
import '../domain/experience.dart';
import 'xp_ledger.dart';

class DriftExperienceRepository implements ExperienceRepository {
  DriftExperienceRepository(this._db, this._clock) : _ledger = XpLedger(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _ledger;
  late final _events = RowMemory(_db, _db.xpEvents, orderBy: 'id');

  @override
  Stream<List<XpEvent>> watchEvents() => _db.observe([_db.xpEvents], _events.load);

  @override
  Stream<List<AchievementUnlock>> watchUnlocks() => _db.observe(
    [_db.achievementUnlocks],
    () => (_db.select(
      _db.achievementUnlocks,
    )..orderBy([(u) => OrderingTerm.desc(u.unlockedAt)])).get(),
  );

  @override
  Future<bool> unlock(String key, {required int xp}) => _db.transaction(() async {
    final existing = await (_db.select(
      _db.achievementUnlocks,
    )..where((u) => u.key.equals(key))).getSingleOrNull();
    if (existing != null) return false;
    final now = _clock();
    await _db
        .into(_db.achievementUnlocks)
        .insert(
          AchievementUnlocksCompanion.insert(
            key: key,
            day: Day.of(now),
            unlockedAt: now.toUtc(),
          ),
        );
    if (xp > 0) await _ledger.award('achievement:$key', XpSource.achievement, xp);
    return true;
  });
}
