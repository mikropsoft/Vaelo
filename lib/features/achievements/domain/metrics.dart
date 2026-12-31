import 'dart:math' as math;

import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../finance/domain/finance.dart';
import '../../tasks/domain/task.dart';

/// The lifetime figures badges are judged by. Each is only worked out when
/// someone asks for it, and those for badges that are already won are not.
class ActivityMetrics {
  ActivityMetrics(this._data);

  final DataSnapshot _data;

  late final _done = [..._data.tasks.where((t) => t.task.isDone)];
  int get tasksCompleted => _done.length;

  /// Longest run of days with at least one completed task.
  late final int taskDayStreak = longestRun(_done.map((t) => t.task.completedDay!));
  late final int highPriorityCompleted = _done
      .where((t) => t.task.priority == TaskPriority.high)
      .length;

  late final int bestHabitStreak = _data.habitProgress
      .map((h) => h.longestStreak(_data.today))
      .fold(0, math.max);
  late final int habitCheckIns = _data.habitProgress.fold(
    0,
    (sum, h) => sum + h.doneDays.length,
  );

  int get focusSessions => _data.sessions.length;
  late final int focusMinutes =
      _data.sessions.fold(0, (sum, s) => sum + s.elapsedSeconds) ~/ 60;
  late final int bestFocusDayMinutes = () {
    final seconds = <Day, int>{};
    for (final s in _data.sessions) {
      seconds.update(s.day, (v) => v + s.elapsedSeconds, ifAbsent: () => s.elapsedSeconds);
    }
    return seconds.values.fold(0, math.max) ~/ 60;
  }();

  late final int goalsCompleted = _data.goals.where((g) => g.goal.isCompleted).length;
  late final int milestonesCompleted = _data.goals.fold(
    0,
    (sum, g) => sum + g.milestones.where((m) => m.isDone).length,
  );

  late final _written = [..._data.journal.where((j) => j.texts.any((text) => text.isNotEmpty))];
  int get journalEntries => _written.length;
  late final int journalDayStreak = longestRun(_written.map((j) => j.entry.day));

  late final int notesWritten = _data.notes.where((n) => !n.isBlank).length;
  late final int reviewsCompleted = _data.reviews
      .where((r) => r.wins.isNotEmpty || r.lessons.isNotEmpty)
      .length;
  int get level => _data.level.level;
  int get eventsPlanned => _data.events.length;

  /// Days on which money was written down by hand.
  late final int moneyDays = {
    for (final entry in _data.entries)
      if (entry.subscriptionDue == null) entry.day,
  }.length;

  /// Past months in which more came in than went out.
  late final int monthsInPlus = () {
    final current = _data.moneyMonths.monthOf(_data.today);
    final totals = <Day, ({int income, int net})>{};
    for (final entry in _data.entries) {
      final month = _data.moneyMonths.monthOf(entry.day);
      if (!month.isBefore(current)) continue;
      final (:income, :net) = totals[month] ?? (income: 0, net: 0);
      totals[month] = (
        income: income + (entry.kind == EntryKind.income ? entry.amount : 0),
        net: net + entry.signedAmount,
      );
    }
    return totals.values.where((month) => month.income > 0 && month.net > 0).length;
  }();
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
