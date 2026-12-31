import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../calendar/domain/agenda.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/domain/finance.dart';
import '../../finance/domain/finance_summary.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit_math.dart';
import '../../journal/domain/journal.dart';
import '../../review/domain/weekly_review.dart';
import '../../settings/domain/app_settings.dart' show DayHours;
import '../../statistics/domain/period_report.dart';
import '../../tasks/domain/task.dart';
import '../../timeline/domain/memories.dart';

/// Everything the Today screen shows, worked out from the shared snapshot.
class TodayOverview {
  TodayOverview(this.data, this.now, {this.hours = const DayHours(), this.isWhole = true})
    : today = data.today;

  final DataSnapshot data;
  final DateTime now;
  final DayHours hours;

  /// Whether more than the tasks, habits, events, goals and focus sessions are
  /// known already.
  final bool isWhole;
  final Day today;

  late final PeriodReport report = PeriodReport(data, DayRange.single(today));

  late final List<TaskItem> overdue = [
    for (final item in data.tasks)
      if (!item.task.isDone && item.task.dueDay != null && item.task.dueDay!.isBefore(today))
        item,
  ]..sort((a, b) => a.task.dueDay!.compareTo(b.task.dueDay!));

  /// Open tasks due today: the most important first, then by time.
  late final List<TaskItem> open =
      [
        for (final item in data.tasks)
          if (!item.task.isDone && item.task.dueDay == today) item,
      ]..sort((a, b) {
        final byPriority = b.task.priority.index.compareTo(a.task.priority.index);
        final byTime = (a.task.dueMinutes ?? 1440).compareTo(b.task.dueMinutes ?? 1440);
        return byPriority != 0 ? byPriority : byTime;
      });

  late final int priorities = open.where((t) => t.task.priority == TaskPriority.high).length;

  late final List<HabitProgress> habits = [
    for (final habit in data.activeHabits)
      if (habit.isRelevantOn(today)) habit,
  ];

  late final int habitsDone = habits.where((h) => h.isDoneOn(today)).length;

  late final int habitsMissedYesterday = data.activeHabits.where((h) {
    final yesterday = today.addDays(-1);
    return h.isScheduledOn(yesterday) && !h.isDoneOn(yesterday);
  }).length;

  /// Tasks finished today or still due today, and habits scheduled for today.
  /// Flexible weekly habits only count once they are done.
  int get plannedCount => report.plannedTasks.length + report.habits.expected;
  int get doneCount => report.plannedDone + report.habits.done;
  double? get completion => plannedCount == 0 ? null : doneCount / plannedCount;

  /// Share of the waking day that has passed.
  double get dayProgress => hours.passed(now.hour * 60 + now.minute);

  late final List<EventDate> events = upcomingEvents(data.events, now, withinDays: 7);

  late final List<GoalItem> goals =
      [
        for (final item in data.goals)
          if (!item.goal.isCompleted && !item.goal.startDay.isAfter(today)) item,
      ]..sort((a, b) {
        final far = today.addDays(100000);
        return (a.goal.endDay ?? far).compareTo(b.goal.endDay ?? far);
      });

  /// The month money is counted in, by the calendar month that names it.
  late final Day moneyMonth = data.moneyMonths.monthOf(today);

  late final FinanceSummary month = FinanceSummary(
    range: data.moneyMonths.of(moneyMonth),
    entries: data.entries,
    subscriptions: data.subscriptions,
  );

  late final List<BudgetStatus> budgets = budgetStatuses(
    month,
    budgets: data.budgets,
    entries: data.entries,
    months: data.moneyMonths,
  )..sort((a, b) => b.ratio.compareTo(a.ratio));

  late final Subscription? nextRenewal =
      (data.subscriptions.where((s) => s.isRunning).toList()
            ..sort((a, b) => a.nextDue.compareTo(b.nextDue)))
          .firstOrNull;

  late final JournalItem? journal = data.journal.where((j) => j.entry.day == today).firstOrNull;

  late final List<Memory> memories = memoriesOf(data);

  late final DayRange week = data.week(today);

  late final List<WeeklyIntention> intentions = [
    for (final intention in data.intentions)
      if (intention.weekStart == week.weekKey) intention,
  ];

  /// The week to review: this one in its last three days, the previous one in
  /// the first two of the next. Null in between, or once its review is written.
  Day? get reviewDue {
    final passed = today.difference(week.start);
    if (passed > 1 && passed < 4) return null;
    final due = passed >= 4 ? week : week.previous;
    final written = data.reviews.any((r) => r.weekStart == due.weekKey && r.isWritten);
    return written || PeriodReport(data, due).isEmpty ? null : due.start;
  }
}
