import '../../../core/domain/data_snapshot.dart';
import '../../../core/utils/typed_text.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/domain/finance.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit.dart';
import '../../journal/domain/journal.dart';
import '../../notes/domain/note.dart';
import '../../review/domain/weekly_review.dart';
import '../../tasks/domain/task.dart';

/// Where something can be found.
enum SearchArea { tasks, habits, goals, notes, calendar, money, journal, review }

/// Everything that contains the words of a query, area by area.
class SearchResults {
  /// [categoryName] is empty for things without a category.
  SearchResults(
    DataSnapshot data,
    String query, {
    String Function(int? categoryId) categoryName = _noName,
  }) : this._(data, TextSearch(query), categoryName);

  SearchResults._(DataSnapshot data, this.search, String Function(int? categoryId) nameOf)
    : tasks = _find(data.tasks, search, textsOfTask, (t) => nameOf(t.task.categoryId))
        ..sort(_openFirst),
      habits = _find(data.habits, search, textsOfHabit, (h) => nameOf(h.categoryId)),
      goals = _find(data.goals, search, textsOfGoal, (g) => nameOf(g.goal.categoryId)),
      notes = _find(data.notes, search, (n) => n.texts, (n) => nameOf(n.note.categoryId)),
      events = _find(data.events, search, textsOfEvent),
      entries = _find(data.entries, search, textsOfEntry, (e) => nameOf(e.categoryId)),
      subscriptions = _find(
        data.subscriptions,
        search,
        textsOfSubscription,
        (s) => nameOf(s.categoryId),
      ),
      journal = _find(data.journal, search, (j) => j.texts),
      reviews = _find(data.reviews, search, textsOfReview),
      intentions = _find(data.intentions, search, (i) => [i.title])
        ..sort((a, b) => b.weekStart.compareTo(a.weekStart));

  final TextSearch search;
  final List<TaskItem> tasks;
  final List<Habit> habits;
  final List<GoalItem> goals;
  final List<NoteItem> notes;
  final List<CalendarEvent> events;
  final List<LedgerEntry> entries;
  final List<Subscription> subscriptions;
  final List<JournalItem> journal;
  final List<WeeklyReview> reviews;
  final List<WeeklyIntention> intentions;

  static List<String> textsOfTask(TaskItem item) => item.texts;
  static List<String> textsOfHabit(Habit habit) => [habit.name, habit.description];
  static List<String> textsOfGoal(GoalItem item) => [
    item.goal.title,
    item.goal.description,
    for (final milestone in item.milestones) milestone.title,
  ];
  static List<String> textsOfEvent(CalendarEvent event) => [
    event.title,
    event.description,
    event.location,
  ];
  static List<String> textsOfEntry(LedgerEntry entry) => [entry.description];
  static List<String> textsOfSubscription(Subscription sub) => [sub.name, sub.note];
  static List<String> textsOfReview(WeeklyReview review) => [review.wins, review.lessons];

  int countIn(SearchArea area) => switch (area) {
    SearchArea.tasks => tasks.length,
    SearchArea.habits => habits.length,
    SearchArea.goals => goals.length,
    SearchArea.notes => notes.length,
    SearchArea.calendar => events.length,
    SearchArea.money => entries.length + subscriptions.length,
    SearchArea.journal => journal.length,
    SearchArea.review => reviews.length + intentions.length,
  };

  /// The areas in which something was found.
  List<SearchArea> get areas => [
    for (final area in SearchArea.values)
      if (countIn(area) > 0) area,
  ];

  bool get isEmpty => areas.isEmpty;

  static String _noName(int? categoryId) => '';

  static List<T> _find<T extends Object>(
    Iterable<T> items,
    TextSearch search,
    Iterable<String> Function(T item) texts, [
    String Function(T item)? more,
  ]) => search.isEmpty
      ? []
      : [
          for (final item in items)
            if (search.finds(item, () => texts(item), more: more?.call(item) ?? '')) item,
        ];

  static int _openFirst(TaskItem a, TaskItem b) => a.task.isDone == b.task.isDone
      ? b.task.updatedAt.compareTo(a.task.updatedAt)
      : (a.task.isDone ? 1 : -1);
}
