import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import 'calendar_event.dart';

/// What becomes of a repeating event when one of its dates is moved and all the
/// others go along: the lesson on Tuesdays is on Wednesdays from now on. Dates
/// that were deleted stay deleted, wherever they are now.
class SeriesShift {
  const SeriesShift._(this.start, this.rule, this.until, this._place);

  factory SeriesShift(CalendarEvent event, {required Day from, required Day to}) {
    final rule = event.recurrence!;
    final shift = to.difference(from);
    final (Day start, Recurrence moved, Day Function(Day day) place) = switch (rule.unit) {
      RecurrenceUnit.daily => (
        event.startDay.addDays(shift),
        rule,
        (day) => day.addDays(shift),
      ),
      RecurrenceUnit.weekly => _weekly(event, rule, from, to),
      RecurrenceUnit.monthly || RecurrenceUnit.yearly => _monthly(event, rule, from, to),
    };
    return SeriesShift._(start, moved, _until(event, place), place);
  }

  final Day start;
  final Recurrence rule;

  /// A series that ends keeps as many dates as it had.
  final Day? until;
  final Day Function(Day day) _place;

  Set<Day> skipped(Iterable<Day> days) => {for (final day in days) _place(day)};

  /// Where the date on [day] is now.
  Day place(Day day) => _place(day);

  static (Day, Recurrence, Day Function(Day)) _weekly(
    CalendarEvent event,
    Recurrence rule,
    Day from,
    Day to,
  ) {
    final shift = to.difference(from);
    final moved = rule.movedAlong(from, to);
    if (rule.weekdays.length < 2 || shift % 7 == 0) {
      return (event.startDay.addDays(shift), moved, (day) => day.addDays(shift));
    }
    // Monday and Thursday: only the Mondays move.
    Day place(Day day) => day.weekday == from.weekday ? day.addDays(shift) : day;
    var start = place(event.startDay);
    var day = event.startDay;
    for (var i = 0; i < rule.weekdays.length; i++) {
      day = rule.onOrAfter(event.startDay, day.addDays(1));
      start = Day.min(start, place(day));
    }
    return (start, moved, place);
  }

  static (Day, Recurrence, Day Function(Day)) _monthly(
    CalendarEvent event,
    Recurrence rule,
    Day from,
    Day to,
  ) {
    final months = monthsBetween(from, to);
    final moved = rule.anchoredTo(to);
    Day place(Day day) {
      final month = day.startOfMonth.addMonths(months);
      return switch (moved.monthWeekday) {
        null => month.addMonths(0, anchor: moved.anchorDay),
        final weekday => weekday.within(month.year, month.month),
      };
    }

    return from == to
        ? (event.startDay, rule, (day) => day)
        : (place(event.startDay), moved, place);
  }

  static Day? _until(CalendarEvent event, Day Function(Day day) place) {
    final until = event.untilDay;
    if (until == null) return null;
    final rule = event.recurrence!;
    var last = event.startDay;
    // The last date is at most one turn of the rule before the end.
    final turn = switch (rule.unit) {
      RecurrenceUnit.daily => rule.interval,
      RecurrenceUnit.weekly => 7 * rule.interval,
      RecurrenceUnit.monthly => 31 * rule.interval,
      RecurrenceUnit.yearly => 366 * rule.interval,
    };
    var day = rule.onOrAfter(event.startDay, until.addDays(-turn));
    while (!day.isAfter(until)) {
      last = day;
      day = rule.onOrAfter(event.startDay, day.addDays(1));
    }
    return Day.max(until, place(last));
  }
}
