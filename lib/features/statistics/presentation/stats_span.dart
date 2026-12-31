import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';

enum StatsSpan {
  day,
  week,
  month,
  year;

  DayRange around(Day day, Formats fmt) => switch (this) {
    StatsSpan.day => DayRange.single(day),
    StatsSpan.week => fmt.week(day),
    StatsSpan.month => DayRange.month(day),
    StatsSpan.year => DayRange(Day(day.year, 1, 1), Day(day.year, 12, 31)),
  };

  Day step(Day day, int by) => switch (this) {
    StatsSpan.day => day.addDays(by),
    StatsSpan.week => day.addDays(7 * by),
    StatsSpan.month => day.startOfMonth.addMonths(by),
    StatsSpan.year => day.startOfMonth.addMonths(12 * by),
  };
}
