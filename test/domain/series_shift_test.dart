import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/calendar/domain/series_shift.dart';
import 'package:vaelo/features/tasks/domain/recurrence.dart';

/// All dates of a repeating event follow the one that was moved.
void main() {
  CalendarEvent event(Day start, Recurrence rule, {Day? until}) => CalendarEvent(
    id: 1,
    title: 'Lesson',
    description: '',
    location: '',
    startDay: start,
    endDay: start,
    startMinutes: 600,
    endMinutes: 660,
    hue: Hue.sky,
    reminderOffset: null,
    recurrence: rule,
    untilDay: until,
    skippedDays: const {},
    createdAt: DateTime(2026),
  );

  test('every few days', () {
    final shift = SeriesShift(
      event(
        Day(2026, 3, 2),
        const Recurrence(unit: RecurrenceUnit.daily, interval: 3),
        until: Day(2026, 3, 12),
      ),
      from: Day(2026, 3, 5),
      to: Day(2026, 3, 7),
    );
    expect(shift.start, Day(2026, 3, 4));
    expect(shift.until, Day(2026, 3, 13), reason: 'the last one was on the 11th');
    expect(shift.skipped([Day(2026, 3, 8)]), {Day(2026, 3, 10)});
  });

  test('on two days of the week, only one of them moves', () {
    // Mondays and Thursdays, and the Thursday becomes a Friday.
    final shift = SeriesShift(
      event(Day(2026, 3, 2), const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1, 4})),
      from: Day(2026, 3, 5),
      to: Day(2026, 3, 6),
    );
    expect(shift.rule.weekdays, {1, 5});
    expect(shift.start, Day(2026, 3, 2));
    expect(shift.place(Day(2026, 3, 9)), Day(2026, 3, 9));
    expect(shift.place(Day(2026, 3, 12)), Day(2026, 3, 13));
    expect(shift.until, isNull);
  });

  test('a date can move in front of the first one', () {
    // Wednesdays and Fridays from a Wednesday on, and Friday becomes Tuesday.
    final shift = SeriesShift(
      event(Day(2026, 3, 4), const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {3, 5})),
      from: Day(2026, 3, 6),
      to: Day(2026, 3, 3),
    );
    expect(shift.rule.weekdays, {2, 3});
    expect(shift.start, Day(2026, 3, 3));
  });

  test('a whole week later all of them move', () {
    final shift = SeriesShift(
      event(Day(2026, 3, 2), const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1, 4})),
      from: Day(2026, 3, 5),
      to: Day(2026, 3, 12),
    );
    expect(shift.rule.weekdays, {1, 4});
    expect(shift.start, Day(2026, 3, 9));
  });

  test('a day of the month, also the last one', () {
    final monthly = event(
      Day(2026, 1, 15),
      const Recurrence(unit: RecurrenceUnit.monthly, anchorDay: 15),
      until: Day(2026, 4, 20),
    );
    final later = SeriesShift(monthly, from: Day(2026, 3, 15), to: Day(2026, 3, 31));
    expect(later.start, Day(2026, 1, 31));
    expect(later.place(Day(2026, 2, 15)), Day(2026, 2, 28));
    expect(later.until, Day(2026, 4, 30));
    final next = SeriesShift(monthly, from: Day(2026, 3, 15), to: Day(2026, 4, 2));
    expect(next.start, Day(2026, 2, 2));
    final same = SeriesShift(monthly, from: Day(2026, 3, 15), to: Day(2026, 3, 15));
    expect((same.start, same.until), (Day(2026, 1, 15), Day(2026, 4, 20)));
  });

  test('once a year', () {
    final shift = SeriesShift(
      event(Day(2024, 5, 6), const Recurrence(unit: RecurrenceUnit.yearly, anchorDay: 6)),
      from: Day(2026, 5, 6),
      to: Day(2026, 6, 1),
    );
    expect(shift.start, Day(2024, 6, 1));
    expect(shift.place(Day(2025, 5, 6)), Day(2025, 6, 1));
  });
}
