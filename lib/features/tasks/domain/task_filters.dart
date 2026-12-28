import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';
import 'task.dart';

enum TaskView {
  today,
  upcoming,
  overdue,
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

class TaskFilter {
  const TaskFilter({
    this.view = TaskView.today,
    this.query = '',
    this.priority,
    this.categoryId,
    this.tagId,
  });

  final TaskView view;
  final String query;
  final TaskPriority? priority;
  final int? categoryId;
  final int? tagId;

  bool get hasFacets => priority != null || categoryId != null || tagId != null;

  TaskFilter copyWith({
    TaskView? view,
    String? query,
    TaskPriority? Function()? priority,
    int? Function()? categoryId,
    int? Function()? tagId,
  }) => TaskFilter(
    view: view ?? this.view,
    query: query ?? this.query,
    priority: priority == null ? this.priority : priority(),
    categoryId: categoryId == null ? this.categoryId : categoryId(),
    tagId: tagId == null ? this.tagId : tagId(),
  );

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
      if (priority != null && task.priority != priority) return false;
      if (categoryId != null && task.categoryId != categoryId) return false;
      if (tagId != null && !item.tags.any((t) => t.id == tagId)) return false;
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
