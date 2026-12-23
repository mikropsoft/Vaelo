import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/day.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/habit.dart';

class DriftHabitRepository implements HabitRepository {
  DriftHabitRepository(this._db, this._clock) : _xp = XpLedger(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;

  @override
  Stream<List<Habit>> watchHabits() => _db.observe(
    [_db.habits],
    () =>
        (_db.select(_db.habits)..orderBy([
              (h) => OrderingTerm(expression: h.sortOrder),
              (h) => OrderingTerm(expression: h.id),
            ]))
            .get(),
  );

  @override
  Stream<List<HabitLog>> watchLogs() => _db.observe(
    [_db.habitLogs],
    () => (_db.select(_db.habitLogs)..orderBy([(l) => OrderingTerm(expression: l.day)])).get(),
  );

  @override
  Future<int> save(HabitDraft draft) => _db.transaction(() async {
    final name = draft.name.trim();
    if (name.isEmpty) throw ArgumentError.value(draft.name, 'name', 'must not be empty');
    final fields = HabitsCompanion(
      name: Value(name),
      description: Value(draft.description.trim()),
      categoryId: Value(draft.categoryId),
      hue: Value(draft.hue),
      icon: Value(draft.icon),
      schedule: Value(draft.schedule),
      targetCount: Value(draft.targetCount),
      startDay: Value(draft.startDay),
      reminderMinutes: Value(draft.reminderMinutes),
    );
    final id = draft.id;
    if (id != null) {
      await (_db.update(_db.habits)..where((h) => h.id.equals(id))).write(fields);
      return id;
    }
    final last = _db.habits.sortOrder.max();
    final row = await (_db.selectOnly(_db.habits)..addColumns([last])).getSingle();
    return _db
        .into(_db.habits)
        .insert(
          fields.copyWith(
            sortOrder: Value((row.read(last) ?? -1) + 1),
            createdAt: Value(_clock().toUtc()),
          ),
        );
  });

  @override
  Future<void> setCount(int habitId, Day day, int count) => _db.transaction(() async {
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

    final key = 'habit:$habitId:${day.iso}';
    if (count >= habit.targetCount) {
      await _xp.award(key, XpSource.habit, XpRules.habit);
    } else {
      await _xp.revoke(key);
    }
  });

  @override
  Future<void> setArchived(int id, {required bool archived}) =>
      (_db.update(_db.habits)..where((h) => h.id.equals(id))).write(
        HabitsCompanion(archivedAt: Value(archived ? _clock().toUtc() : null)),
      );

  @override
  Future<void> reorder(List<int> orderedIds) => _db.transaction(() async {
    for (final (index, id) in orderedIds.indexed) {
      await (_db.update(
        _db.habits,
      )..where((h) => h.id.equals(id))).write(HabitsCompanion(sortOrder: Value(index)));
    }
  });

  @override
  Future<void> delete(int id) => (_db.delete(_db.habits)..where((h) => h.id.equals(id))).go();
}
