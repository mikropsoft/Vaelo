import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/overlays.dart';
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
      : recurrence.nextAfterCompletion(due: task.dueDay!, today: today);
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
  final before = task.dueDay;
  await repository.reschedule(task.id, tomorrow);
  if (!context.mounted) return;
  Toasts.show(
    context,
    l10n.tasksPostponedToast,
    icon: VIcon.calendar,
    actionLabel: before == null ? null : l10n.commonUndo,
    onAction: before == null ? null : () => repository.reschedule(task.id, before),
  );
}

Future<bool> deleteTask(BuildContext context, WidgetRef ref, Task task) async {
  final l10n = context.l10n;
  final ok = await confirmAction(
    context,
    title: l10n.tasksDeleteTitle,
    message: l10n.tasksDeleteMessage,
    confirmLabel: l10n.commonDelete,
  );
  if (ok) await ref.read(taskRepositoryProvider).delete(task.id);
  return ok;
}
