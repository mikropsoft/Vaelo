import 'dart:convert';

import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';
import 'task.dart';

enum TaskView {
  today,
  upcoming,
  overdue,
  undated,
  all,
  done;

  /// Whether [task] is shown here at [now], which is on [today].
  bool holds(Task task, DateTime now, Day today) => switch (this) {
    TaskView.today =>
      task.isDone
          ? task.completedDay == today
          : task.dueDay != null && !task.dueDay!.isAfter(today),
    TaskView.upcoming => !task.isDone && task.dueDay != null && task.dueDay!.isAfter(today),
    TaskView.overdue =>
      !task.isDone &&
          task.dueDay != null &&
          !task.dueDay!.isAfter(today) &&
          (task.dueDay != today || task.isOverdue(now)),
    TaskView.undated => !task.isDone && task.dueDay == null,
    TaskView.all => !task.isDone,
    TaskView.done => task.isDone,
  };

  /// How much there is in each view. What is done only counts among the done.
  static Map<TaskView, int> count(List<TaskItem> items, DateTime now) {
    final today = Day.of(now);
    final counts = {for (final view in values) view: 0};
    for (final TaskItem(:task) in items) {
      if (task.isDone) {
        counts[done] = counts[done]! + 1;
        continue;
      }
      for (final view in values) {
        if (view.holds(task, now, today)) counts[view] = counts[view]! + 1;
      }
    }
    return counts;
  }
}

/// How open tasks are sorted. Their [own] order is the one from dragging.
enum TaskOrder {
  own,
  due,
  priority,
  title,
  newest;

  int compare(Task a, Task b) {
    final first = switch (this) {
      own => 0,
      due => _byDue(a, b),
      priority => b.priority.index.compareTo(a.priority.index),
      title => _titleKey(a).compareTo(_titleKey(b)),
      newest => b.createdAt.compareTo(a.createdAt),
    };
    if (first != 0) return first;
    if (this == priority) {
      final byDue = _byDue(a, b);
      if (byDue != 0) return byDue;
    }
    return a.sortOrder.compareTo(b.sortOrder);
  }

  /// Folding a title takes longer than comparing it, and is needed only once.
  static final _titles = Expando<String>();
  static String _titleKey(Task task) => _titles[task] ??= searchKey(task.title);

  /// Tasks without a date come last, and those without a time after the ones
  /// that have one.
  static int _byDue(Task a, Task b) {
    final (day, other) = (a.dueDay, b.dueDay);
    if (day == null || other == null) {
      return (day == null ? 1 : 0) - (other == null ? 1 : 0);
    }
    final byDay = day.compareTo(other);
    return byDay != 0 ? byDay : (a.dueMinutes ?? 1440).compareTo(b.dueMinutes ?? 1440);
  }
}

/// What can be done with a task by swiping over it.
enum TaskSwipe { done, postpone, move, focus, edit, delete, none }

class TaskFilter {
  const TaskFilter({
    this.view = TaskView.today,
    this.query = '',
    this.priorities = const {},
    this.categoryIds = const {},
    this.tags = const {},
  });

  factory TaskFilter.fromJson(Map<String, dynamic> json) => TaskFilter(
    view: TaskView.values.byName(json['view'] as String),
    priorities: {
      for (final name in json['priorities'] as List<dynamic>)
        TaskPriority.values.byName(name as String),
    },
    categoryIds: {...(json['categories'] as List<dynamic>).cast<int>()},
    tags: {...(json['tags'] as List<dynamic>).cast<String>()},
  );

  final TaskView view;
  final String query;

  /// Of each kind any one is enough, and an empty kind lets everything pass.
  final Set<TaskPriority> priorities;
  final Set<int> categoryIds;

  /// Tags by name, as one that is no longer used loses its number.
  final Set<String> tags;

  bool get hasFacets => priorities.isNotEmpty || categoryIds.isNotEmpty || tags.isNotEmpty;

  /// The same view without anything left out.
  TaskFilter get bare => TaskFilter(view: view);

  TaskFilter copyWith({
    TaskView? view,
    String? query,
    Set<TaskPriority>? priorities,
    Set<int>? categoryIds,
    Set<String>? tags,
  }) => TaskFilter(
    view: view ?? this.view,
    query: query ?? this.query,
    priorities: priorities ?? this.priorities,
    categoryIds: categoryIds ?? this.categoryIds,
    tags: tags ?? this.tags,
  );

  /// What of it is worth keeping, which the query is not.
  Map<String, dynamic> toJson() => {
    'view': view.name,
    'priorities': [for (final priority in priorities) priority.name]..sort(),
    'categories': categoryIds.toList()..sort(),
    'tags': tags.toList()..sort(),
  };

  bool sameChoice(TaskFilter other) => jsonEncode(toJson()) == jsonEncode(other.toJson());

  /// [categoryName] lets the query find the names of categories as well.
  List<TaskItem> apply(
    List<TaskItem> items,
    DateTime now, {
    TaskOrder order = TaskOrder.own,
    String Function(int? categoryId)? categoryName,
  }) {
    final today = Day.of(now);
    final search = TextSearch(query);
    final result = items.where((item) {
      final task = item.task;
      if (!view.holds(task, now, today)) return false;
      if (priorities.isNotEmpty && !priorities.contains(task.priority)) return false;
      if (categoryIds.isNotEmpty && !categoryIds.contains(task.categoryId)) return false;
      if (tags.isNotEmpty && !item.tags.any((tag) => tags.contains(tag.name))) return false;
      return search.finds(
        item,
        () => item.texts,
        more: categoryName?.call(task.categoryId) ?? '',
      );
    }).toList();

    result.sort((a, b) {
      if (a.task.isDone != b.task.isDone) return a.task.isDone ? 1 : -1;
      if (a.task.isDone) return b.task.completedAt!.compareTo(a.task.completedAt!);
      if (view == TaskView.upcoming || view == TaskView.overdue && order == TaskOrder.own) {
        final byDay = a.task.dueDay!.compareTo(b.task.dueDay!);
        if (byDay != 0) return byDay;
      }
      return order.compare(a.task, b.task);
    });
    return result;
  }
}

/// A filter the user has given a name.
class SavedFilter {
  const SavedFilter(this.name, this.filter);

  static List<SavedFilter> decode(String raw) => [
    for (final item in jsonDecode(raw) as List<dynamic>)
      SavedFilter((item as Map<String, dynamic>)['name'] as String, TaskFilter.fromJson(item)),
  ];

  static String encode(List<SavedFilter> filters) => jsonEncode([
    for (final saved in filters) {'name': saved.name, ...saved.filter.toJson()},
  ]);

  final String name;
  final TaskFilter filter;

  /// The same after the tag [from] has become [to], or is gone.
  SavedFilter withTag(String from, String? to) => !filter.tags.contains(from)
      ? this
      : SavedFilter(name, filter.copyWith(tags: {...filter.tags, ?to}..remove(from)));

  @override
  bool operator ==(Object other) =>
      other is SavedFilter && other.name == name && other.filter.sameChoice(filter);

  @override
  int get hashCode => name.hashCode;
}
