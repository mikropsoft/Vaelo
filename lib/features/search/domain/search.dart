import '../../../core/utils/typed_text.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/domain/finance.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit.dart';
import '../../journal/domain/journal.dart';
import '../../notes/domain/note.dart';
import '../../review/domain/weekly_review.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../../tasks/domain/task.dart';

/// Everything that contains the words of a query, area by area.
class SearchResults {
  SearchResults(DataSnapshot data, String query) : this._(data, query, TextSearch(query));

  SearchResults._(DataSnapshot data, String query, TextSearch search)
    : tasks = _find(
        data.tasks,
        search,
        (t) => [
          t.task.title,
          t.task.description,
          ...t.subtasks.map((s) => s.title),
          ...t.tags.map((tag) => tag.name),
        ],
      )..sort(_openFirst),
      habits = _find(data.habits, search, (h) => [h.name, h.description]),
      goals = _find(
        data.goals,
        search,
        (g) => [g.goal.title, g.goal.description, ...g.milestones.map((m) => m.title)],
      ),
      notes = search.isEmpty ? const [] : data.notes.where((n) => n.matches(query)).toList(),
      events = _find(data.events, search, (e) => [e.title, e.description, e.location]),
      entries = _find(data.entries, search, (e) => [e.description]),
      subscriptions = _find(data.subscriptions, search, (s) => [s.name, s.note]),
      journal = search.isEmpty
          ? const []
          : data.journal.where((j) => j.matches(query)).toList(),
      reviews = _find(data.reviews, search, (r) => [r.wins, r.lessons]),
      intentions = _find(data.intentions, search, (i) => [i.title])
        ..sort((a, b) => b.weekStart.compareTo(a.weekStart));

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

  bool get isEmpty =>
      tasks.isEmpty &&
      habits.isEmpty &&
      goals.isEmpty &&
      notes.isEmpty &&
      events.isEmpty &&
      entries.isEmpty &&
      subscriptions.isEmpty &&
      journal.isEmpty &&
      reviews.isEmpty &&
      intentions.isEmpty;

  static List<T> _find<T>(
    Iterable<T> items,
    TextSearch search,
    Iterable<String> Function(T item) texts,
  ) => search.isEmpty ? [] : items.where((item) => texts(item).any(search.matches)).toList();

  static int _openFirst(TaskItem a, TaskItem b) => a.task.isDone == b.task.isDone
      ? b.task.updatedAt.compareTo(a.task.updatedAt)
      : (a.task.isDone ? 1 : -1);
}
