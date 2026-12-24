import '../../../core/domain/day.dart';
import '../../achievements/domain/experience.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/domain/finance.dart';
import '../../focus/domain/focus.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit.dart';
import '../../habits/domain/habit_math.dart';
import '../../journal/domain/journal.dart';
import '../../notes/domain/note.dart';
import '../../review/domain/weekly_review.dart';
import '../../tasks/domain/task.dart';

/// Everything the app knows at one moment.
///
/// Dashboard, Weekly Review, Statistics, Life Timeline and Achievements are all
/// computed from this one object, so they can never disagree.
class DataSnapshot {
  DataSnapshot({
    required this.today,
    this.tasks = const [],
    this.postponements = const [],
    this.habits = const [],
    List<HabitLog> habitLogs = const [],
    List<HabitChange> habitChanges = const [],
    List<HabitPause> habitPauses = const [],
    this.goals = const [],
    this.notes = const [],
    this.entries = const [],
    this.subscriptions = const [],
    this.budgets = const [],
    this.events = const [],
    this.sessions = const [],
    this.journal = const [],
    this.reviews = const [],
    this.intentions = const [],
    this.xp = const [],
    this.unlocks = const [],
    this.focusPlan = const FocusPlan(),
    this.firstWeekday = DateTime.monday,
  }) : habitProgress = _groupHabits(habits, habitLogs, habitChanges, habitPauses, firstWeekday);

  final Day today;
  final List<TaskItem> tasks;
  final List<Postponement> postponements;
  final List<Habit> habits;

  /// One calculator per habit, in the habits' order.
  final List<HabitProgress> habitProgress;
  final List<GoalItem> goals;
  final List<NoteItem> notes;
  final List<LedgerEntry> entries;
  final List<Subscription> subscriptions;
  final List<Budget> budgets;
  final List<CalendarEvent> events;
  final List<FocusSession> sessions;
  final List<JournalItem> journal;
  final List<WeeklyReview> reviews;
  final List<WeeklyIntention> intentions;
  final List<XpEvent> xp;
  final List<AchievementUnlock> unlocks;
  final FocusPlan focusPlan;

  /// The day weeks begin on.
  final int firstWeekday;

  DayRange week(Day day) => DayRange.week(day, firstWeekday);

  late final Iterable<HabitProgress> activeHabits = habitProgress.where(
    (h) => !h.habit.isArchived,
  );

  late final LevelProgress level = LevelProgress(xp.fold(0, (sum, e) => sum + e.amount));

  static List<HabitProgress> _groupHabits(
    List<Habit> habits,
    List<HabitLog> logs,
    List<HabitChange> changes,
    List<HabitPause> pauses,
    int firstWeekday,
  ) {
    final byHabit = <int, List<HabitLog>>{};
    for (final log in logs) {
      byHabit.putIfAbsent(log.habitId, () => []).add(log);
    }
    return [
      for (final habit in habits)
        HabitProgress(
          habit,
          byHabit[habit.id] ?? const [],
          changes: changes,
          pauses: pauses,
          firstWeekday: firstWeekday,
        ),
    ];
  }
}
