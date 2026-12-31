import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/v_icons.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/pickers.dart';
import '../../habits/domain/habit.dart';
import '../../tasks/domain/task.dart';
import '../domain/focus.dart';

/// What the task or habit is called that the time is spent on, or null.
final focusAimNameProvider = Provider.family<String?, FocusAim>((ref, aim) {
  if (aim.taskId case final id?) {
    final tasks = ref.watch(tasksProvider).value ?? const <TaskItem>[];
    return tasks.where((t) => t.id == id).firstOrNull?.task.title;
  }
  if (aim.habitId case final id?) {
    final habits = ref.watch(habitsProvider).value ?? const <Habit>[];
    return habits.where((h) => h.id == id).firstOrNull?.name;
  }
  return null;
});

/// Asks what the time is for. What is done or archived is only offered if it is
/// the [current] choice.
Future<FocusAim?> pickFocusAim(BuildContext context, WidgetRef ref, FocusAim current) async {
  final l10n = context.l10n;
  final tasks = ref.read(tasksProvider).value ?? const <TaskItem>[];
  final habits = ref.read(habitsProvider).value ?? const <Habit>[];
  final picked = await pickOption<FocusAim>(
    context,
    title: l10n.focusTaskPick,
    selected: current,
    options: [
      PickOption(noFocusAim, l10n.focusTaskNone, icon: VIcon.focus),
      for (final habit in habits)
        if (!habit.isArchived || habit.id == current.habitId)
          PickOption((taskId: null, habitId: habit.id), habit.name, icon: VIcon.habits),
      for (final item in tasks)
        if (!item.task.isDone || item.id == current.taskId)
          PickOption((taskId: item.id, habitId: null), item.task.title, icon: VIcon.tasks),
    ],
  );
  return picked?.value;
}
