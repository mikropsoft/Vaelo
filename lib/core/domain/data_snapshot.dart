import '../../features/achievements/domain/experience.dart';
import '../../features/calendar/domain/calendar_event.dart';
import '../../features/finance/domain/account.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/finance/domain/money_months.dart';
import '../../features/focus/domain/focus.dart';
import '../../features/goals/domain/goal.dart';
import '../../features/habits/domain/habit.dart';
import '../../features/habits/domain/habit_math.dart';
import '../../features/journal/domain/journal.dart';
import '../../features/notes/domain/note.dart';
import '../../features/review/domain/weekly_review.dart';
import '../../features/tasks/domain/task.dart';
import 'day.dart';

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
    this.habitProgress = const [],
    this.goals = const [],
    this.notes = const [],
    this.entries = const [],
    this.subscriptions = const [],
    this.budgets = const [],
    this.accounts = const [],
    this.transfers = const [],
    this.events = const [],
    this.sessions = const [],
    this.journal = const [],
    this.reviews = const [],
    this.intentions = const [],
    this.xp = const [],
    this.unlocks = const [],
    this.focusPlan = const FocusPlan(),
    this.firstWeekday = DateTime.monday,
    this.moneyMonths = const MoneyMonths(),
  });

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
  final List<Account> accounts;
  final List<Transfer> transfers;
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
  final MoneyMonths moneyMonths;

  DayRange week(Day day) => DayRange.week(day, firstWeekday);

  late final Iterable<HabitProgress> activeHabits = habitProgress.where(
    (h) => !h.habit.isArchived,
  );

  /// The first day on which something worth keeping was done.
  late final Day? firstDay = xp.fold(
    null,
    (first, event) => first == null || event.day.isBefore(first) ? event.day : first,
  );

  late final LevelProgress level = LevelProgress(xp.fold(0, (sum, e) => sum + e.amount));
}
