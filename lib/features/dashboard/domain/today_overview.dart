import '../../../core/domain/day.dart';
import '../../calendar/domain/agenda.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/domain/finance.dart';
import '../../finance/domain/finance_summary.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit_math.dart';
import '../../journal/domain/journal.dart';
import '../../review/domain/weekly_review.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../../statistics/domain/period_report.dart';
import '../../tasks/domain/task.dart';

/// Everything the Today screen shows, worked out from the shared snapshot.
class TodayOverview {
  TodayOverview(this.data, this.now) : today = data.today;

  final DataSnapshot data;
  final DateTime now;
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

  /// Share of a waking day (06:00 to 23:00) that has passed.
  double get dayProgress => ((now.hour * 60 + now.minute - 360) / 1020).clamp(0, 1).toDouble();

  late final List<CalendarEvent> events = upcomingEvents(data.events, now, withinDays: 7);

  late final List<GoalItem> goals =
      [
        for (final item in data.goals)
          if (!item.goal.isCompleted && !item.goal.startDay.isAfter(today)) item,
      ]..sort((a, b) {
        final far = today.addDays(100000);
        return (a.goal.endDay ?? far).compareTo(b.goal.endDay ?? far);
      });

  late final FinanceSummary month = FinanceSummary(
    range: DayRange.month(today),
    entries: data.entries,
    subscriptions: data.subscriptions,
  );

  late final Subscription? nextRenewal =
      (data.subscriptions.where((s) => !s.paused).toList()
            ..sort((a, b) => a.nextDue.compareTo(b.nextDue)))
          .firstOrNull;

  late final JournalItem? journal = data.journal.where((j) => j.entry.day == today).firstOrNull;

  late final List<WeeklyIntention> intentions = [
    for (final intention in data.intentions)
      if (intention.weekStart == today.startOfWeek()) intention,
  ];

  /// The week to review: this one from Friday, the last one until Tuesday.
  /// Null in between, or once its review is written.
  Day? get reviewDue {
    final Day week;
    if (today.weekday >= DateTime.friday) {
      week = today.startOfWeek();
    } else if (today.weekday <= DateTime.tuesday) {
      week = today.startOfWeek().addDays(-7);
    } else {
      return null;
    }
    final written = data.reviews.any(
      (r) => r.weekStart == week && (r.wins.isNotEmpty || r.lessons.isNotEmpty),
    );
    return written || PeriodReport(data, DayRange.week(week)).isEmpty ? null : week;
  }
}
