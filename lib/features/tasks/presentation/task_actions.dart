import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/overlays.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/task.dart';

/// Completes or reopens a task and offers to undo it.
Future<void> toggleTask(BuildContext context, WidgetRef ref, Task task) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final fmt = context.fmt;
  final today = ref.read(todayProvider);
  final done = !task.isDone;
  await repository.setDone(task.id, done: done);
  if (!done || !context.mounted) return;
  final recurrence = task.recurrence;
  final next = recurrence == null || task.dueDay == null
      ? null
      : recurrence.nextAfterCompletion(due: task.dueDay!, today: today, series: task.seriesDay);
  Toasts.show(
    context,
    next == null
        ? l10n.tasksCompletedToast
        : l10n.tasksCompletedNext(fmt.relative(next, today)),
    actionLabel: l10n.commonUndo,
    onAction: () => repository.setDone(task.id, done: false),
  );
}

Future<void> postponeTask(BuildContext context, WidgetRef ref, Task task) async {
  final repository = ref.read(taskRepositoryProvider);
  final l10n = context.l10n;
  final tomorrow = ref.read(todayProvider).addDays(1);
  final moves = await repository.reschedule([task.id], tomorrow);
  if (!context.mounted || moves.isEmpty) return;
  Toasts.show(
    context,
    l10n.tasksPostponedToast,
    icon: VIcon.calendar,
    actionLabel: l10n.commonUndo,
    onAction: () => repository.undoReschedule(moves),
  );
}

Future<bool> deleteTask(BuildContext context, WidgetRef ref, Task task) => deleteToTrash(
  context,
  ref,
  title: context.l10n.tasksDeleteTitle,
  delete: () => ref.read(taskRepositoryProvider).delete(task.id),
);
