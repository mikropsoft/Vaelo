import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/habit.dart';
import '../domain/habit_math.dart';

class DriftHabitRepository implements HabitRepository {
  DriftHabitRepository(this._db, this._clock)
    : _xp = XpLedger(_db, _clock),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;
  final TrashStore _trash;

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
  Stream<List<HabitChange>> watchChanges() =>
      _db.observe([_db.habitChanges], _db.select(_db.habitChanges).get);

  @override
  Stream<List<HabitPause>> watchPauses() =>
      _db.observe([_db.habitPauses], _db.select(_db.habitPauses).get);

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
      unit: Value(draft.unit.trim()),
      goalId: Value(draft.goalId),
      startDay: Value(draft.startDay),
      reminderMinutes: Value(draft.reminderMinutes),
    );
    final id = draft.id;
    if (id != null) {
      await _db.claim('habits', id);
      await _keepOldRules(id, draft);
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
    final habit = await _find(habitId);
    if (habit == null) return;
    final target = HabitProgress(
      habit,
      const [],
      changes: await _changesOf(habitId),
    ).targetOn(day);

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
    if (count >= target) {
      await _xp.award(key, XpSource.habit, XpRules.habit);
    } else {
      await _xp.revoke(key);
    }
  });

  @override
  Future<void> setArchived(int id, {required bool archived}) => _db.transaction(() async {
    final habit = await _find(id);
    if (habit == null || habit.isArchived == archived) return;
    final now = _clock();
    if (habit.archivedAt case final since?) {
      // Nothing was expected in the archive, so nothing was missed there.
      final from = Day.of(since);
      final last = Day.of(now).addDays(-1);
      if (!from.isAfter(last)) await _addPause(id, from, last);
    }
    await (_db.update(_db.habits)..where((h) => h.id.equals(id))).write(
      HabitsCompanion(archivedAt: Value(archived ? now.toUtc() : null)),
    );
  });

  @override
  Future<void> pause(int id, {Day? until}) => _db.transaction(() async {
    final today = Day.of(_clock());
    if (await _find(id) == null || until != null && until.isBefore(today)) return;
    await _endPauses(id, today);
    await _addPause(id, today, until);
  });

  @override
  Future<void> resume(int id) => _db.transaction(() => _endPauses(id, Day.of(_clock())));

  @override
  Future<void> reorder(List<int> orderedIds) => _db.transaction(() async {
    for (final (index, id) in orderedIds.indexed) {
      await (_db.update(
        _db.habits,
      )..where((h) => h.id.equals(id))).write(HabitsCompanion(sortOrder: Value(index)));
    }
  });

  @override
  Future<int?> delete(int id) async {
    final habit = await _find(id);
    return habit == null ? null : _trash.discard(TrashKind.habit, id, title: habit.name);
  }

  Future<Habit?> _find(int id) =>
      (_db.select(_db.habits)..where((h) => h.id.equals(id))).getSingleOrNull();

  Future<List<HabitChange>> _changesOf(int id) =>
      (_db.select(_db.habitChanges)..where((c) => c.habitId.equals(id))).get();

  /// Remembers the rules that applied until yesterday. A second change on the
  /// same day keeps the first note, which already describes the past.
  Future<void> _keepOldRules(int id, HabitDraft draft) async {
    final before = await _find(id);
    if (before == null) return;
    if (before.schedule == draft.schedule && before.targetCount == draft.targetCount) return;
    final today = Day.of(_clock());
    if (!before.startDay.isBefore(today)) {
      final earlier = await (_db.select(
        _db.habitLogs,
      )..where((l) => l.habitId.equals(id) & l.day.isSmallerThanValue(today.iso))).get();
      if (earlier.isEmpty) return;
    }
    await _db
        .into(_db.habitChanges)
        .insert(
          HabitChangesCompanion.insert(
            habitId: id,
            untilDay: today,
            schedule: before.schedule,
            targetCount: before.targetCount,
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  Future<void> _addPause(int id, Day from, Day? until) => _db
      .into(_db.habitPauses)
      .insert(HabitPausesCompanion.insert(habitId: id, fromDay: from, untilDay: Value(until)));

  /// Ends every pause that would still reach [today].
  Future<void> _endPauses(int id, Day today) async {
    final pauses = await (_db.select(
      _db.habitPauses,
    )..where((p) => p.habitId.equals(id))).get();
    for (final pause in pauses) {
      if (pause.untilDay?.isBefore(today) ?? false) continue;
      final row = _db.habitPauses.id.equals(pause.id);
      if (pause.fromDay.isBefore(today)) {
        await (_db.update(
          _db.habitPauses,
        )..where((_) => row)).write(HabitPausesCompanion(untilDay: Value(today.addDays(-1))));
      } else {
        await (_db.delete(_db.habitPauses)..where((_) => row)).go();
      }
    }
  }
}
