import 'package:collection/collection.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../habits/domain/habit_math.dart';
import '../../tasks/domain/task.dart';

enum GoalHorizon { short, long }

enum GoalTracking { milestones, tasks, value, habits }

class Goal {
  const Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.horizon,
    required this.tracking,
    required this.categoryId,
    required this.hue,
    required this.startDay,
    required this.endDay,
    required this.targetValue,
    required this.startValue,
    required this.unit,
    required this.completedAt,
    required this.completedDay,
    this.sortOrder = 0,
    required this.createdAt,
  });

  final int id;
  final String title;
  final String description;
  final GoalHorizon horizon;
  final GoalTracking tracking;
  final int? categoryId;
  final Hue hue;
  final Day startDay;
  final Day? endDay;

  /// The number to reach, or how often linked habits are to be done.
  final double? targetValue;

  /// Where the number stood in the beginning, above the target for goals that
  /// count down. Null in goals from version 1.0.0, which did not ask for it.
  final double? startValue;
  final String unit;
  final DateTime? completedAt;
  final Day? completedDay;
  final int sortOrder;
  final DateTime createdAt;

  bool get isCompleted => completedAt != null;
}

class Milestone {
  const Milestone({
    required this.id,
    required this.goalId,
    required this.title,
    required this.dueDay,
    required this.completedAt,
    required this.completedDay,
    required this.sortOrder,
  });

  final int id;
  final int goalId;
  final String title;
  final Day? dueDay;
  final DateTime? completedAt;
  final Day? completedDay;
  final int sortOrder;

  bool get isDone => completedAt != null;
}

/// The value of a number-tracked goal at the end of [day].
class GoalValue {
  const GoalValue({
    required this.id,
    required this.goalId,
    required this.day,
    required this.value,
  });

  final int id;
  final int goalId;
  final Day day;
  final double value;
}

class GoalItem {
  GoalItem({
    required this.goal,
    this.milestones = const [],
    this.values = const [],
    this.tasks = const [],
    this.habits = const [],
  });

  final Goal goal;
  final List<Milestone> milestones;

  /// Ordered by day.
  final List<GoalValue> values;
  final List<Task> tasks;

  /// The habits that work towards this goal.
  final List<HabitProgress> habits;

  int get id => goal.id;
  double get currentValue => values.isEmpty ? startValue : values.last.value;

  /// Goals without a recorded start began at zero, unless their first number
  /// was already above the target.
  late final double startValue =
      goal.startValue ??
      switch (values.firstOrNull?.value) {
        final first? when first > (goal.targetValue ?? 0) => first,
        _ => 0,
      };

  int get tasksDone => tasks.where((t) => t.isDone).length;

  /// How many tasks it takes. A repeating task counts with every occurrence up
  /// to the goal's end. Without an end there is always one more to come, so
  /// the open follow-up of a finished one is left out.
  late final int tasksTotal = tasks.fold(0, (sum, task) => sum + _occurrences(task));

  int _occurrences(Task task) {
    final rule = task.recurrence;
    final due = task.dueDay;
    if (task.isDone || rule == null || due == null) return 1;
    final least = task.spawnedFromId == null ? 1 : 0;
    final (until, times) = (task.untilDay, task.timesLeft);
    final last = [?goal.endDay, ?until].minOrNull;
    if (last == null) return times ?? least;
    if (due.isAfter(last)) return least;
    var count = 1;
    for (
      var day = rule.nextAfterCompletion(due: due, today: due, series: task.seriesDay);
      !day.isAfter(last) && count != times;
      day = rule.next(day)
    ) {
      count++;
    }
    return count;
  }

  /// How often linked habits were done since the goal began.
  int habitDays([Day? until]) => habits.fold(
    0,
    (sum, habit) =>
        sum +
        habit.doneDays
            .where(
              (day) => !day.isBefore(goal.startDay) && (until == null || !day.isAfter(until)),
            )
            .length,
  );

  double get progress => progressAt(null);

  /// Progress between 0 and 1 as it stood at the end of [day].
  double progressAt(Day? day) {
    bool by(Day? done) => done != null && (day == null || !done.isAfter(day));
    if (by(goal.completedDay)) return 1;
    final double raw;
    switch (goal.tracking) {
      case GoalTracking.milestones:
        if (milestones.isEmpty) return 0;
        raw = milestones.where((m) => by(m.completedDay)).length / milestones.length;
      case GoalTracking.tasks:
        if (tasksTotal == 0) return 0;
        raw = tasks.where((t) => by(t.completedDay)).length / tasksTotal;
      case GoalTracking.value:
        final way = (goal.targetValue ?? 0) - startValue;
        if (way == 0) return 0;
        var value = startValue;
        for (final entry in values) {
          if (day != null && entry.day.isAfter(day)) break;
          value = entry.value;
        }
        raw = (value - startValue) / way;
      case GoalTracking.habits:
        final target = goal.targetValue ?? 0;
        if (target <= 0) return 0;
        raw = habitDays(day) / target;
    }
    return raw.clamp(0, 1).toDouble();
  }
}

class MilestoneDraft {
  const MilestoneDraft({this.id, required this.title, this.dueDay});
  final int? id;
  final String title;
  final Day? dueDay;
}

class GoalDraft {
  const GoalDraft({
    this.id,
    required this.title,
    this.description = '',
    this.horizon = GoalHorizon.short,
    this.tracking = GoalTracking.milestones,
    this.categoryId,
    required this.hue,
    required this.startDay,
    this.endDay,
    this.targetValue,
    this.startValue,
    this.unit = '',
    this.milestones = const [],
  });

  final int? id;
  final String title;
  final String description;
  final GoalHorizon horizon;
  final GoalTracking tracking;
  final int? categoryId;
  final Hue hue;
  final Day startDay;
  final Day? endDay;
  final double? targetValue;
  final double? startValue;
  final String unit;
  final List<MilestoneDraft> milestones;
}

abstract interface class GoalRepository {
  Stream<List<GoalItem>> watchAll();

  Future<int> save(GoalDraft draft);
  Future<void> setMilestoneDone(int milestoneId, {required bool done});

  /// Records the number of a goal, for today unless a [day] is given.
  Future<void> setValue(int goalId, double value, {Day? day});
  Future<void> setCompleted(int goalId, {required bool completed});
  Future<void> reorder(List<int> orderedIds);

  /// Moves the goal to the trash and returns its place there.
  Future<int?> delete(int id);
}
