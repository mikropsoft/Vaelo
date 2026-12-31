import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../../habits/domain/habit.dart';
import '../../habits/domain/habit_math.dart';
import '../domain/goal.dart';

class DriftGoalRepository implements GoalRepository {
  DriftGoalRepository(this._db, this._clock)
    : _xp = XpLedger(_db, _clock),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;
  final TrashStore _trash;

  @override
  Stream<List<GoalItem>> watchAll() => _db.observe(
    [
      _db.goals,
      _db.milestones,
      _db.goalValues,
      _db.tasks,
      _db.habits,
      _db.habitLogs,
      _db.habitChanges,
    ],
    () => _db.transaction(() async {
      final goals =
          await (_db.select(_db.goals)..orderBy([
                (g) => OrderingTerm(expression: g.sortOrder),
                (g) => OrderingTerm(expression: g.id),
              ]))
              .get();
      final milestones = await (_db.select(
        _db.milestones,
      )..orderBy([(m) => OrderingTerm(expression: m.sortOrder)])).get();
      final values = await (_db.select(
        _db.goalValues,
      )..orderBy([(v) => OrderingTerm(expression: v.day)])).get();
      final tasks =
          await (_db.select(_db.tasks)
                ..where((t) => t.goalId.isNotNull())
                ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
              .get();

      final habits =
          await (_db.select(_db.habits)
                ..where((h) => h.goalId.isNotNull())
                ..orderBy([(h) => OrderingTerm(expression: h.sortOrder)]))
              .get();
      final habitIds = [for (final habit in habits) habit.id];
      final logs = habits.isEmpty
          ? const <HabitLog>[]
          : await (_db.select(_db.habitLogs)..where((l) => l.habitId.isIn(habitIds))).get();
      final changes = habits.isEmpty
          ? const <HabitChange>[]
          : await (_db.select(_db.habitChanges)..where((c) => c.habitId.isIn(habitIds))).get();

      final milestonesByGoal = milestones.groupListsBy((m) => m.goalId);
      final valuesByGoal = values.groupListsBy((v) => v.goalId);
      final tasksByGoal = tasks.groupListsBy((t) => t.goalId!);
      final habitsByGoal = habits.groupListsBy((h) => h.goalId!);
      return [
        for (final goal in goals)
          GoalItem(
            goal: goal,
            milestones: milestonesByGoal[goal.id] ?? const [],
            values: valuesByGoal[goal.id] ?? const [],
            tasks: tasksByGoal[goal.id] ?? const [],
            habits: [
              for (final habit in habitsByGoal[goal.id] ?? const <Habit>[])
                HabitProgress(habit, logs, changes: changes),
            ],
          ),
      ];
    }),
  );

  @override
  Future<int> save(GoalDraft draft) => _db.transaction(() async {
    final title = draft.title.trim();
    if (title.isEmpty) throw ArgumentError.value(draft.title, 'title', 'must not be empty');
    final fields = GoalsCompanion(
      title: Value(title),
      description: Value(draft.description.trim()),
      horizon: Value(draft.horizon),
      tracking: Value(draft.tracking),
      categoryId: Value(draft.categoryId),
      hue: Value(draft.hue),
      startDay: Value(draft.startDay),
      endDay: Value(draft.endDay),
      targetValue: Value(draft.targetValue),
      startValue: Value(draft.startValue),
      unit: Value(draft.unit.trim()),
    );
    final int id;
    if (draft.id == null) {
      final last = _db.goals.sortOrder.max();
      final row = await (_db.selectOnly(_db.goals)..addColumns([last])).getSingle();
      id = await _db
          .into(_db.goals)
          .insert(
            fields.copyWith(
              sortOrder: Value((row.read(last) ?? -1) + 1),
              createdAt: Value(_clock().toUtc()),
            ),
          );
    } else {
      id = draft.id!;
      await _db.claim('goals', id);
      await (_db.update(_db.goals)..where((g) => g.id.equals(id))).write(fields);
    }

    final kept = draft.milestones.where((m) => m.title.trim().isNotEmpty).toList();
    final keptIds = kept.map((m) => m.id).nonNulls.toList();
    await (_db.delete(
      _db.milestones,
    )..where((m) => m.goalId.equals(id) & m.id.isNotIn(keptIds))).go();
    for (final (index, milestone) in kept.indexed) {
      final row = MilestonesCompanion(
        goalId: Value(id),
        title: Value(milestone.title.trim()),
        dueDay: Value(milestone.dueDay),
        sortOrder: Value(index),
      );
      if (milestone.id == null) {
        await _db.into(_db.milestones).insert(row);
      } else {
        await (_db.update(
          _db.milestones,
        )..where((m) => m.id.equals(milestone.id!) & m.goalId.equals(id))).write(row);
      }
    }
    return id;
  });

  @override
  Future<void> setMilestoneDone(int milestoneId, {required bool done}) =>
      _db.transaction(() async {
        final now = _clock();
        final milestone = await (_db.select(
          _db.milestones,
        )..where((m) => m.id.equals(milestoneId))).getSingleOrNull();
        if (milestone == null || milestone.isDone == done) return;
        await (_db.update(_db.milestones)..where((m) => m.id.equals(milestoneId))).write(
          MilestonesCompanion(
            completedAt: Value(done ? now.toUtc() : null),
            completedDay: Value(done ? Day.of(now) : null),
          ),
        );
        if (done) {
          await _xp.award(XpSource.milestone, milestoneId, XpRules.milestone);
        } else {
          await _xp.revoke(XpSource.milestone, milestoneId);
        }
      });

  @override
  Future<void> setValue(int goalId, double value, {Day? day}) => _db
      .into(_db.goalValues)
      .insert(
        GoalValuesCompanion.insert(goalId: goalId, day: day ?? Day.of(_clock()), value: value),
        onConflict: DoUpdate(
          (_) => GoalValuesCompanion(value: Value(value)),
          target: [_db.goalValues.goalId, _db.goalValues.day],
        ),
      );

  @override
  Future<void> setCompleted(int goalId, {required bool completed}) => _db.transaction(() async {
    final now = _clock();
    final goal = await (_db.select(
      _db.goals,
    )..where((g) => g.id.equals(goalId))).getSingleOrNull();
    if (goal == null || goal.isCompleted == completed) return;
    await (_db.update(_db.goals)..where((g) => g.id.equals(goalId))).write(
      GoalsCompanion(
        completedAt: Value(completed ? now.toUtc() : null),
        completedDay: Value(completed ? Day.of(now) : null),
      ),
    );
    if (completed) {
      await _xp.award(XpSource.goal, goalId, XpRules.goal);
    } else {
      await _xp.revoke(XpSource.goal, goalId);
    }
  });

  @override
  Future<void> reorder(List<int> orderedIds) => _db.transaction(() async {
    for (final (index, id) in orderedIds.indexed) {
      await (_db.update(
        _db.goals,
      )..where((g) => g.id.equals(id))).write(GoalsCompanion(sortOrder: Value(index)));
    }
  });

  @override
  Future<int?> delete(int id) async {
    final goal = await (_db.select(_db.goals)..where((g) => g.id.equals(id))).getSingleOrNull();
    return goal == null ? null : _trash.discard(TrashKind.goal, id, title: goal.title);
  }
}
