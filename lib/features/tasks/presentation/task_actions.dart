import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/task.dart';
import 'task_editor.dart';

/// Completes or reopens a task and offers to undo it.
Future<void> toggleTask(BuildContext context, WidgetRef ref, Task task) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final fmt = context.fmt;
  final today = ref.read(todayProvider);
  final done = !task.isDone;
  await repository.setDone(task.id, done: done);
  if (!done || !context.mounted) return;
  final next = task.nextDue(today);
  Toasts.show(
    context,
    next == null
        ? l10n.tasksCompletedToast
        : l10n.tasksCompletedNext(fmt.relative(next, today)),
    actionLabel: l10n.commonUndo,
    onAction: () => repository.setDone(task.id, done: false),
  );
}

/// Opens the editor with a new task like [item], and shows it once it is saved.
Future<void> duplicateTask(BuildContext context, WidgetRef ref, TaskItem item) async {
  final id = await showTaskEditor(
    context,
    draft: TaskDraft.copyOf(item, today: ref.read(todayProvider)),
  );
  if (id != null && context.mounted) context.pushReplacement('/tasks/$id');
}

/// Moves a task to tomorrow, or a later one to the day after its own.
Future<void> postponeTask(BuildContext context, WidgetRef ref, Task task) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final fmt = context.fmt;
  final today = ref.read(todayProvider);
  final day = task.postponed(today);
  final moves = await repository.reschedule([task.id], day);
  if (!context.mounted || moves.isEmpty) return;
  Toasts.show(
    context,
    day == today.addDays(1)
        ? l10n.tasksPostponedToast
        : l10n.tasksMovedTo(fmt.relative(day, today)),
    icon: VIcon.calendar,
    actionLabel: l10n.commonUndo,
    onAction: () => repository.undoReschedule(moves),
  );
}

/// Deletes a task, or only the next date of one that repeats. Returns whether
/// the task itself is gone.
Future<bool> deleteTask(BuildContext context, WidgetRef ref, Task task) async {
  final l10n = context.l10n;
  if (!task.isDone && _nextAfterSkip(task, ref.read(todayProvider)) != null) {
    final picked = await pickOption<bool>(
      context,
      title: l10n.tasksDeleteTitle,
      options: [
        PickOption(
          true,
          l10n.calendarDeleteOne(context.fmt.shortDate(task.dueDay!)),
          icon: VIcon.calendar,
        ),
        PickOption(false, l10n.calendarDeleteAll, icon: VIcon.repeat),
      ],
    );
    if (picked == null || !context.mounted) return false;
    if (picked.value!) {
      await _skipTask(context, ref, task);
      return false;
    }
  }
  return deleteToTrash(
    context,
    ref,
    title: l10n.tasksDeleteTitle,
    delete: () => ref.read(taskRepositoryProvider).delete(task.id),
  );
}

Day? _nextAfterSkip(Task task, Day today) => switch (task.dueDay) {
  null => null,
  final due => task.nextDue(Day.max(due, today)),
};

Future<void> _skipTask(BuildContext context, WidgetRef ref, Task task) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final fmt = context.fmt;
  final today = ref.read(todayProvider);
  final next = _nextAfterSkip(task, today);
  final move = await repository.skip(task.id);
  if (move == null || next == null || !context.mounted) return;
  Toasts.show(
    context,
    l10n.tasksSkippedToast(fmt.relative(next, today)),
    icon: VIcon.calendar,
    actionLabel: l10n.commonUndo,
    onAction: () => repository.undoReschedule([move]),
  );
}

/// What can be done with several tasks at once. Each returns whether it was.
Future<bool> completeTasks(BuildContext context, WidgetRef ref, List<Task> tasks) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final ids = [
    for (final task in tasks)
      if (!task.isDone) task.id,
  ];
  await repository.setAllDone(ids, done: true);
  if (!context.mounted) return true;
  Toasts.show(
    context,
    l10n.tasksDoneMany(ids.length),
    actionLabel: l10n.commonUndo,
    onAction: () => repository.setAllDone(ids, done: false),
  );
  return true;
}

Future<bool> moveTasks(BuildContext context, WidgetRef ref, List<Task> tasks) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final fmt = context.fmt;
  final today = ref.read(todayProvider);
  final picked = await pickDay(
    context,
    today: today,
    title: l10n.tasksMove,
    initial: tasks.singleOrNull?.dueDay,
  );
  final day = picked?.value;
  if (day == null) return false;
  final moves = await repository.reschedule([
    for (final task in tasks)
      if (!task.isDone) task.id,
  ], day);
  if (!context.mounted || moves.isEmpty) return true;
  Toasts.show(
    context,
    l10n.tasksMovedTo(fmt.relative(day, today)),
    icon: VIcon.calendar,
    actionLabel: l10n.commonUndo,
    onAction: () => repository.undoReschedule(moves),
  );
  return true;
}

Future<bool> deleteTasks(BuildContext context, WidgetRef ref, List<Task> tasks) =>
    deleteAllToTrash(
      context,
      ref,
      title: context.l10n.tasksDeleteMany(tasks.length),
      delete: () => ref.read(taskRepositoryProvider).deleteAll([for (final t in tasks) t.id]),
    );
