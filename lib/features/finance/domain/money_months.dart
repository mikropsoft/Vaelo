import '../../../core/domain/day.dart';

/// What happens to the rest of a budget at the end of a month.
enum CarryOver {
  off,

  /// It is added to the next month and then gone.
  last,

  /// It adds up from month to month.
  all,
}

/// The months money is counted in. They may begin on payday instead of the 1st
/// and are named after the calendar month most of their days lie in.
class MoneyMonths {
  const MoneyMonths({this.startDay = 1, this.carryOver = CarryOver.off});

  /// 1 to 31. In shorter months it is their last day.
  final int startDay;

  final CarryOver carryOver;

  bool get isCalendar => startDay == 1;

  /// The days of the month that is named like the one [month] lies in.
  DayRange of(Day month) {
    final first = month.startOfMonth.addMonths(startDay > 16 ? -1 : 0);
    return DayRange(
      first.addMonths(0, anchor: startDay),
      first.addMonths(1, anchor: startDay).addDays(-1),
    );
  }

  /// The first of the calendar month that names the one [day] lies in.
  Day monthOf(Day day) {
    final month = day.startOfMonth;
    final range = of(month);
    if (day.isBefore(range.start)) return month.addMonths(-1);
    return day.isAfter(range.end) ? month.addMonths(1) : month;
  }

  @override
  bool operator ==(Object other) =>
      other is MoneyMonths && other.startDay == startDay && other.carryOver == carryOver;

  @override
  int get hashCode => Object.hash(startDay, carryOver);
}
