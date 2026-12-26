import '../../../core/domain/day.dart';
import '../../habits/domain/habit.dart';
import 'period_report.dart';

/// A whole year at a glance.
class YearSummary {
  YearSummary(this.report);

  /// The report of the year.
  final PeriodReport report;

  /// One report for each month, from January on.
  late final List<PeriodReport> months = [
    for (var i = 0; i < 12; i++)
      PeriodReport(report.data, DayRange.month(report.range.start.addMonths(i))),
  ];

  late final int checkIns = report.data.habitProgress.fold(
    0,
    (sum, habit) => sum + habit.doneDays.where(report.range.contains).length,
  );

  late final int goalsReached = report.data.goals
      .where((item) => item.goal.completedDay != null)
      .where((item) => report.range.contains(item.goal.completedDay!))
      .length;

  late final int notesWritten = report.data.notes
      .where((item) => !item.isBlank && report.range.contains(Day.of(item.note.createdAt)))
      .length;

  late final int badges = report.data.unlocks
      .where((unlock) => report.range.contains(unlock.day))
      .length;

  /// The month with the highest score. Null while there is only one to choose.
  late final PeriodReport? bestMonth = () {
    final scored = months.where((month) => month.score != null).toList();
    if (scored.length < 2) return null;
    return scored.reduce((best, month) => month.score! > best.score! ? month : best);
  }();

  /// The habit that was done on the most days.
  late final ({Habit habit, int days})? keptHabit = () {
    ({Habit habit, int days})? most;
    for (final progress in report.data.habitProgress) {
      final days = progress.doneDays.where(report.range.contains).length;
      if (days > (most?.days ?? 0)) most = (habit: progress.habit, days: days);
    }
    return most;
  }();
}
