import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/day.dart';
import '../../../core/utils/clock.dart';
import '../domain/experience.dart';
import 'xp_ledger.dart';

class DriftExperienceRepository implements ExperienceRepository {
  DriftExperienceRepository(this._db, this._clock) : _ledger = XpLedger(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _ledger;

  @override
  Stream<List<XpEvent>> watchEvents() => _db.observe([
    _db.xpEvents,
  ], () => (_db.select(_db.xpEvents)..orderBy([(e) => OrderingTerm(expression: e.id)])).get());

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
