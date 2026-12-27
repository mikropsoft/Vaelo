import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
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
