import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/domain/tag.dart';

enum TaskPriority { none, low, medium, high }

class Task {
  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.categoryId,
    required this.goalId,
    required this.dueDay,
    required this.dueMinutes,
    required this.reminderOffset,
    this.extraReminders = const [],
    required this.recurrence,
    this.untilDay,
    this.timesLeft,
    required this.seriesDay,
    this.plannedMinutes,
    required this.completedAt,
    required this.completedDay,
    required this.spawnedFromId,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final String description;
  final TaskPriority priority;
  final int? categoryId;
  final int? goalId;
  final Day? dueDay;

  /// Minutes after midnight, or null for an all-day task.
  final int? dueMinutes;

  /// Minutes before the due moment, or null for no reminder.
  final int? reminderOffset;

  /// Further reminders, counted the same way.
  final List<int> extraReminders;
  final Recurrence? recurrence;

  /// The last day on which a repeating task may be due.
  final Day? untilDay;

  /// How often a repeating task still comes, this time included.
  final int? timesLeft;

  /// The day of the series this occurrence stands for after it was moved, so
  /// that moving one occurrence leaves the others where they are.
  final Day? seriesDay;

  /// How long it is thought to take.
  final int? plannedMinutes;
  final DateTime? completedAt;
  final Day? completedDay;

  /// The recurring task whose completion created this one.
  final int? spawnedFromId;
  final double sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isDone => completedAt != null;

  /// Every reminder, the first one of them in front.
  List<int> get reminders => [?reminderOffset, ...extraReminders];

  /// The date that follows once this one is done or left out on [today], or
  /// null if there is none.
  Day? nextDue(Day today) {
    final (rule, due) = (recurrence, dueDay);
    if (rule == null || due == null || (timesLeft ?? 2) <= 1) return null;
    final next = rule.nextAfterCompletion(due: due, today: today, series: seriesDay);
    final last = untilDay;
    return last != null && next.isAfter(last) ? null : next;
  }

  /// The next day it can be put off to, which is never before the one it has.
  Day postponed(Day today) => (dueDay?.isAfter(today) ?? false ? dueDay! : today).addDays(1);

  bool isOverdue(DateTime now) {
    if (isDone || dueDay == null) return false;
    final today = Day.of(now);
    if (dueDay!.isBefore(today)) return true;
    return dueDay == today && dueMinutes != null && dueMinutes! < now.hour * 60 + now.minute;
  }
}

class Subtask {
  const Subtask({
    required this.id,
    required this.taskId,
    required this.title,
    required this.done,
    required this.sortOrder,
  });

  final int id;
  final int taskId;
  final String title;
  final bool done;
  final int sortOrder;
}

/// A task together with everything the interface shows about it.
class TaskItem {
  const TaskItem({required this.task, this.subtasks = const [], this.tags = const []});

  final Task task;
  final List<Subtask> subtasks;
  final List<Tag> tags;

  int get id => task.id;
  int get subtasksDone => subtasks.where((s) => s.done).length;

  List<String> get texts => [
    task.title,
    task.description,
    for (final step in subtasks) step.title,
    for (final tag in tags) tag.name,
  ];
}

/// A due date that was moved to a later day.
class Postponement {
  const Postponement({
    required this.id,
    required this.taskId,
    required this.fromDay,
    required this.toDay,
    required this.day,
  });

  final int id;
  final int taskId;
  final Day fromDay;
  final Day toDay;

  /// When the user moved it.
  final Day day;
}

/// Where a task stood before it was moved or skipped.
class TaskMove {
  const TaskMove({
    required this.taskId,
    required this.dueDay,
    required this.seriesDay,
    this.timesLeft,
    this.postponementId,
    this.doneSteps = const [],
  });

  final int taskId;
  final Day? dueDay;
  final Day? seriesDay;
  final int? timesLeft;
  final int? postponementId;

  /// Steps that were ticked off and start afresh on the next date.
  final List<int> doneSteps;
}

/// How long a task may take, in minutes, as it is offered.
const plannedChoices = [5, 10, 15, 20, 30, 45, 60, 90, 120, 180, 240, 360, 480];

/// What several tasks can be given at once, as one of them had it before.
class TaskTraits {
  const TaskTraits({
    required this.taskId,
    required this.priority,
    required this.categoryId,
    required this.tags,
  });

  final int taskId;
  final TaskPriority priority;
  final int? categoryId;
  final List<String> tags;
}

class SubtaskDraft {
  const SubtaskDraft({this.id, required this.title, this.done = false});
  final int? id;
  final String title;
  final bool done;
}

class TaskDraft {
  const TaskDraft({
    this.id,
    required this.title,
    this.description = '',
    this.priority = TaskPriority.none,
    this.categoryId,
    this.goalId,
    this.dueDay,
    this.dueMinutes,
    this.reminderOffset,
    this.extraReminders = const [],
    this.recurrence,
    this.untilDay,
    this.timesLeft,
    this.plannedMinutes,
    this.subtasks = const [],
    this.tags = const [],
  });

  TaskDraft.of(TaskItem item)
    : this._from(item, id: item.id, dueDay: item.task.dueDay, keepSteps: true);

  /// A new task like [item]. A day that has passed is left out.
  TaskDraft.copyOf(TaskItem item, {required Day today})
    : this._from(
        item,
        dueDay: item.task.dueDay?.isBefore(today) ?? true ? null : item.task.dueDay,
        keepSteps: false,
      );

  TaskDraft._from(TaskItem item, {this.id, required this.dueDay, required bool keepSteps})
    : title = item.task.title,
      description = item.task.description,
      priority = item.task.priority,
      categoryId = item.task.categoryId,
      goalId = item.task.goalId,
      dueMinutes = dueDay == null ? null : item.task.dueMinutes,
      reminderOffset = dueDay == null ? null : item.task.reminderOffset,
      extraReminders = dueDay == null ? const [] : item.task.extraReminders,
      recurrence = dueDay == null ? null : item.task.recurrence,
      untilDay = dueDay == null ? null : item.task.untilDay,
      timesLeft = dueDay == null ? null : item.task.timesLeft,
      plannedMinutes = item.task.plannedMinutes,
      subtasks = [
        for (final step in item.subtasks)
          SubtaskDraft(
            id: keepSteps ? step.id : null,
            title: step.title,
            done: keepSteps && step.done,
          ),
      ],
      tags = [for (final tag in item.tags) tag.name];

  final int? id;
  final String title;
  final String description;
  final TaskPriority priority;
  final int? categoryId;
  final int? goalId;
  final Day? dueDay;
  final int? dueMinutes;
  final int? reminderOffset;
  final List<int> extraReminders;
  final Recurrence? recurrence;
  final Day? untilDay;
  final int? timesLeft;
  final int? plannedMinutes;
  final List<SubtaskDraft> subtasks;
  final List<String> tags;
}

abstract interface class TaskRepository {
  Stream<List<TaskItem>> watchAll();
  Stream<List<Tag>> watchTags();
  Stream<List<Postponement>> watchPostponements();

  Future<int> save(TaskDraft draft);

  /// Adds tasks from elsewhere and returns their ids.
  Future<List<int>> addAll(List<TaskDraft> drafts);

  /// Takes back [addAll] without a trace in the trash.
  Future<void> removeAll(Iterable<int> ids);
  Future<void> setDone(int id, {required bool done});
  Future<void> setAllDone(Iterable<int> ids, {required bool done});
  Future<void> setSubtaskDone(int subtaskId, {required bool done});

  /// Puts a step below the others.
  Future<void> addSubtask(int taskId, String title);

  /// Moves tasks to [day] and returns what is needed to take that back. A
  /// repeating task only moves this one occurrence.
  Future<List<TaskMove>> reschedule(Iterable<int> ids, Day day);

  /// Leaves out this date of a repeating task and moves it on to the next one.
  /// Returns null if there is no next one.
  Future<TaskMove?> skip(int id);

  /// Takes [reschedule] or [skip] back.
  Future<void> undoReschedule(List<TaskMove> moves);
  Future<void> reorder(List<int> orderedIds);

  /// Gives tasks a priority, a category or more tags, whichever is there, and
  /// returns what is needed to take that back.
  Future<List<TaskTraits>> style(
    Iterable<int> ids, {
    TaskPriority? priority,
    int? Function()? categoryId,
    List<String> addTags,
  });
  Future<void> undoStyle(List<TaskTraits> traits);

  /// Moves the task to the trash and returns its place there.
  Future<int?> delete(int id);
  Future<List<int>> deleteAll(Iterable<int> ids);
}
