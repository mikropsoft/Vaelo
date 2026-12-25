import '../../../core/domain/day.dart';
import '../../finance/domain/finance_summary.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit_math.dart';
import '../../journal/domain/journal.dart';
import '../../tasks/domain/task.dart';
import 'data_snapshot.dart';

class GoalMovement {
  const GoalMovement({required this.item, required this.before, required this.after});
  final GoalItem item;
  final double before;
  final double after;

  double get change => after - before;
}

/// What happened during a span of days. Only counts recorded activity; parts
/// without any data stay null instead of pretending to be zero.
class PeriodReport {
  PeriodReport(this.data, this.range);

  final DataSnapshot data;
  final DayRange range;

  Day get _end => Day.min(range.end, data.today);
  bool get _started => !range.start.isAfter(data.today);

  /// Days of the range that have already begun.
  int get elapsedDays => _started ? _end.difference(range.start) + 1 : 0;

  bool _inside(Day? day) => day != null && range.contains(day);

  late final List<TaskItem> completedTasks = [
    for (final item in data.tasks)
      if (_inside(item.task.completedDay)) item,
  ];

  /// Tasks that were due in the range, plus everything finished in it.
  late final List<TaskItem> plannedTasks = [
    for (final item in data.tasks)
      if (_inside(item.task.completedDay) ||
          _inside(item.task.dueDay) && !item.task.dueDay!.isAfter(data.today))
        item,
  ];

  late final int plannedDone = plannedTasks
      .where((t) => t.task.completedDay != null && !t.task.completedDay!.isAfter(range.end))
      .length;

  double? get taskRate => plannedTasks.isEmpty ? null : plannedDone / plannedTasks.length;

  /// Distinct tasks that were moved to a later day.
  late final List<TaskItem> postponedTasks = () {
    final ids = {
      for (final p in data.postponements)
        if (range.contains(p.day)) p.taskId,
    };
    return [
      for (final item in data.tasks)
        if (ids.contains(item.id)) item,
    ];
  }();

  HabitTally habitTally(HabitProgress habit) => habit.tally(range, data.today);

  /// Habits that were archived since still count for the days before.
  late final HabitTally habits = data.habitProgress.fold(
    const HabitTally(0, 0),
    (sum, h) => sum + habitTally(h),
  );

  double? get habitRate => habits.rate;

  late final int focusSeconds = data.sessions
      .where((s) => range.contains(s.day))
      .fold(0, (sum, s) => sum + s.elapsedSeconds);

  int get focusMinutes => focusSeconds ~/ 60;
  late final int focusSessions = data.sessions.where((s) => range.contains(s.day)).length;

  late final List<GoalMovement> goals = [
    for (final item in data.goals)
      if (!item.goal.startDay.isAfter(_end) &&
          (item.goal.completedDay == null || !item.goal.completedDay!.isBefore(range.start)))
        GoalMovement(
          item: item,
          before: item.progressAt(range.start.addDays(-1)),
          after: item.progressAt(_end),
        ),
  ];

  late final FinanceSummary finance = FinanceSummary(
    range: range,
    entries: data.entries,
    subscriptions: data.subscriptions,
  );

  late final List<JournalItem> journal = [
    for (final item in data.journal)
      if (range.contains(item.entry.day)) item,
  ];

  /// Average mood from 1 to 5.
  double? get mood {
    final moods = journal.map((j) => j.entry.mood).nonNulls.toList();
    if (moods.isEmpty) return null;
    return moods.fold(0, (sum, m) => sum + m.index + 1) / moods.length;
  }

  late final int xp = data.xp
      .where((e) => range.contains(e.day))
      .fold(0, (sum, e) => sum + e.amount);

  bool get isEmpty =>
      plannedTasks.isEmpty &&
      habits.done == 0 &&
      focusSeconds == 0 &&
      finance.entries.isEmpty &&
      journal.isEmpty;

  /// 0 to 100, a weighted mean of tasks (40), habits (30), focus (20) and
  /// journal (10). Areas the user does not use are left out of the mean.
  late final int? score = () {
    if (elapsedDays == 0) return null;
    var weight = 0.0;
    var total = 0.0;
    void add(double? ratio, double share) {
      if (ratio == null) return;
      weight += share;
      total += share * ratio.clamp(0, 1);
    }

    add(taskRate, 40);
    add(habitRate, 30);
    if (_usedBefore(data.sessions.map((s) => s.day))) {
      add(focusMinutes / (data.focusPlan.dailyGoalMinutes * elapsedDays), 20);
    }
    if (_usedBefore(data.journal.map((j) => j.entry.day))) {
      add(journal.length / elapsedDays, 10);
    }
    return weight == 0 ? null : (total / weight * 100).round();
  }();

  bool _usedBefore(Iterable<Day> days) => days.any((d) => !d.isAfter(range.end));

  PeriodReport on(Day day) => PeriodReport(data, DayRange.single(day));
}
