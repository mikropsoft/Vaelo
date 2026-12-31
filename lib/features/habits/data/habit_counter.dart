import 'dart:math';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/day.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/habit.dart';
import '../domain/habit_math.dart';

/// Writes how often a habit was done, together with the XP that goes with it.
class HabitCounter {
  HabitCounter(this._db, this._clock) : _xp = XpLedger(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;

  /// Zero removes the record. Days to come cannot be filled in yet.
  Future<void> set(int habitId, Day day, int count) => _db.transaction(() async {
    final now = _clock();
    if (day.isAfter(Day.of(now))) return;
    final habit = await (_db.select(
      _db.habits,
    )..where((h) => h.id.equals(habitId))).getSingleOrNull();
    if (habit == null) return;

    if (count <= 0) {
      await (_db.delete(
        _db.habitLogs,
      )..where((l) => l.habitId.equals(habitId) & l.day.equalsValue(day))).go();
    } else {
      await _db
          .into(_db.habitLogs)
          .insert(
            HabitLogsCompanion.insert(
              habitId: habitId,
              day: day,
              count: count,
              loggedAt: now.toUtc(),
            ),
            onConflict: DoUpdate(
              (_) => HabitLogsCompanion(count: Value(count), loggedAt: Value(now.toUtc())),
              target: [_db.habitLogs.habitId, _db.habitLogs.day],
            ),
          );
    }

    final done = '$habitId:${day.iso}';
    if (count >= await _targetOn(habit, day)) {
      await _xp.award(XpSource.habit, done, XpRules.habit);
    } else {
      await _xp.revoke(XpSource.habit, done);
    }
  });

  /// Adds to what is stored at that moment, and not to what the screen last
  /// showed. Returns the new count.
  Future<int> add(int habitId, Day day, int amount) => _db.transaction(() async {
    if (day.isAfter(Day.of(_clock()))) return 0;
    final log = await (_db.select(
      _db.habitLogs,
    )..where((l) => l.habitId.equals(habitId) & l.day.equalsValue(day))).getSingleOrNull();
    final count = max(0, (log?.count ?? 0) + amount);
    await set(habitId, day, count);
    return count;
  });

  Future<int> _targetOn(Habit habit, Day day) async {
    final changes = await (_db.select(
      _db.habitChanges,
    )..where((c) => c.habitId.equals(habit.id))).get();
    return HabitProgress(habit, const [], changes: changes).targetOn(day);
  }
}
