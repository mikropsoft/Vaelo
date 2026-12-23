import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';
import 'task.dart';

enum TaskView { today, upcoming, overdue, all, done }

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

  List<TaskItem> apply(List<TaskItem> items, DateTime now) {
    final today = Day.of(now);
    final search = TextSearch(query);
    final result = items.where((item) {
      final task = item.task;
      final inView = switch (view) {
        TaskView.today =>
          task.isDone
              ? task.completedDay == today
              : task.dueDay != null && !task.dueDay!.isAfter(today),
        TaskView.upcoming => !task.isDone && task.dueDay != null && task.dueDay!.isAfter(today),
        TaskView.overdue => task.isOverdue(now),
        TaskView.all => !task.isDone,
        TaskView.done => task.isDone,
      };
      if (!inView) return false;
      if (priority != null && task.priority != priority) return false;
      if (categoryId != null && task.categoryId != categoryId) return false;
      if (tagId != null && !item.tags.any((t) => t.id == tagId)) return false;
      return search.isEmpty ||
          search.matches(task.title) ||
          search.matches(task.description) ||
          item.tags.any((t) => search.matches(t.name)) ||
          item.subtasks.any((s) => search.matches(s.title));
    }).toList();

    result.sort((a, b) {
      if (a.task.isDone != b.task.isDone) return a.task.isDone ? 1 : -1;
      if (a.task.isDone) return b.task.completedAt!.compareTo(a.task.completedAt!);
      if (view == TaskView.upcoming || view == TaskView.overdue) {
        final byDay = a.task.dueDay!.compareTo(b.task.dueDay!);
        if (byDay != 0) return byDay;
      }
      return a.task.sortOrder.compareTo(b.task.sortOrder);
    });
    return result;
  }
}
