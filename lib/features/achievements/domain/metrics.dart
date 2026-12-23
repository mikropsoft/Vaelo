import 'dart:math' as math;

import '../../../core/domain/day.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../../tasks/domain/task.dart';
import 'achievement.dart';

ActivityMetrics measureActivity(DataSnapshot data) {
  final done = data.tasks.where((t) => t.task.isDone).toList();
  final focusByDay = <Day, int>{};
  for (final s in data.sessions) {
    focusByDay.update(s.day, (v) => v + s.elapsedSeconds, ifAbsent: () => s.elapsedSeconds);
  }
  final written = data.journal.where(
    (j) =>
        j.entry.highlight.isNotEmpty || j.entry.reflection.isNotEmpty || j.answers.isNotEmpty,
  );
  return ActivityMetrics(
    tasksCompleted: done.length,
    taskDayStreak: longestRun(done.map((t) => t.task.completedDay!)),
    highPriorityCompleted: done.where((t) => t.task.priority == TaskPriority.high).length,
    bestHabitStreak: data.habitProgress
        .map((h) => h.longestStreak(data.today))
        .fold(0, math.max),
    habitCheckIns: data.habitProgress.fold(0, (sum, h) => sum + h.doneDays.length),
    focusMinutes: data.sessions.fold(0, (sum, s) => sum + s.elapsedSeconds) ~/ 60,
    focusSessions: data.sessions.length,
    bestFocusDayMinutes: focusByDay.values.fold(0, math.max) ~/ 60,
    goalsCompleted: data.goals.where((g) => g.goal.isCompleted).length,
    milestonesCompleted: data.goals.fold(
      0,
      (sum, g) => sum + g.milestones.where((m) => m.isDone).length,
    ),
    journalEntries: written.length,
    journalDayStreak: longestRun(written.map((j) => j.entry.day)),
    notesWritten: data.notes.where((n) => !n.isBlank).length,
    reviewsCompleted: data.reviews
        .where((r) => r.wins.isNotEmpty || r.lessons.isNotEmpty)
        .length,
    level: data.level.level,
  );
}

/// Length of the longest unbroken run of days.
int longestRun(Iterable<Day> days) {
  final sorted = days.map((d) => d.epoch).toSet().toList()..sort();
  var best = 0;
  var run = 0;
  int? previous;
  for (final epoch in sorted) {
    run = previous != null && epoch == previous + 1 ? run + 1 : 1;
    best = math.max(best, run);
    previous = epoch;
  }
  return best;
}
