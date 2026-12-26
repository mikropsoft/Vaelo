import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/features/tasks/domain/recurrence.dart';

void main() {
  test('weekdays move to the next chosen day, then to the next week', () {
    const rule = Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1, 3, 5});
    expect(rule.next(Day(2026, 3, 9)), Day(2026, 3, 11));
    expect(rule.next(Day(2026, 3, 13)), Day(2026, 3, 16));
  });

  test('every second week skips one', () {
    const rule = Recurrence(unit: RecurrenceUnit.weekly, interval: 2, weekdays: {2});
    expect(rule.next(Day(2026, 3, 10)), Day(2026, 3, 24));
  });

  test('the 31st stays the 31st after a short month', () {
    final rule = const Recurrence(unit: RecurrenceUnit.monthly).anchoredTo(Day(2026, 1, 31));
    final february = rule.next(Day(2026, 1, 31));
    expect(february, Day(2026, 2, 28));
    expect(rule.next(february), Day(2026, 3, 31));
  });

  test('weekdays can be counted within their month', () {
    const second = Recurrence(
      unit: RecurrenceUnit.monthly,
      monthWeekday: MonthWeekday(2, DateTime.tuesday),
    );
    expect(second.next(Day(2026, 3, 10)), Day(2026, 4, 14));
    expect(second.next(Day(2026, 4, 14)), Day(2026, 5, 12));
    const last = Recurrence(
      unit: RecurrenceUnit.monthly,
      monthWeekday: MonthWeekday(MonthWeekday.last, DateTime.friday),
    );
    expect(last.next(Day(2026, 1, 30)), Day(2026, 2, 27));
    expect(last.next(Day(2026, 2, 27)), Day(2026, 3, 27));

    expect(MonthWeekday.of(Day(2026, 3, 10)), const [MonthWeekday(2, 2)]);
    expect(MonthWeekday.of(Day(2026, 2, 27)), const [
      MonthWeekday(4, 5),
      MonthWeekday(MonthWeekday.last, 5),
    ]);
    expect(MonthWeekday.of(Day(2026, 1, 30)), const [MonthWeekday(MonthWeekday.last, 5)]);
  });

  test('some things are due again only after they were done', () {
    const rule = Recurrence(unit: RecurrenceUnit.weekly, interval: 2, afterDone: true);
    expect(
      rule.nextAfterCompletion(due: Day(2026, 3, 1), today: Day(2026, 3, 11)),
      Day(2026, 3, 25),
      reason: 'late',
    );
    expect(
      rule.nextAfterCompletion(due: Day(2026, 3, 20), today: Day(2026, 3, 11)),
      Day(2026, 3, 25),
      reason: 'early',
    );
  });

  test('late completion never schedules into the past', () {
    const rule = Recurrence(unit: RecurrenceUnit.daily, interval: 3);
    expect(
      rule.nextAfterCompletion(due: Day(2026, 3, 1), today: Day(2026, 3, 11)),
      Day(2026, 3, 13),
    );
  });

  test('jumping ahead lands on the same days as going step by step', () {
    final start = Day(2026, 1, 31);
    for (final rule in const [
      Recurrence(unit: RecurrenceUnit.daily, interval: 3),
      Recurrence(unit: RecurrenceUnit.weekly, interval: 2, weekdays: {1, 6}),
      Recurrence(unit: RecurrenceUnit.weekly, interval: 3),
      Recurrence(unit: RecurrenceUnit.monthly, interval: 2),
      Recurrence(unit: RecurrenceUnit.monthly),
      Recurrence(
        unit: RecurrenceUnit.monthly,
        interval: 2,
        monthWeekday: MonthWeekday(MonthWeekday.last, DateTime.saturday),
      ),
      Recurrence(unit: RecurrenceUnit.yearly),
    ]) {
      final anchored = rule.anchoredTo(start);
      final days = [start];
      while (days.last.isBefore(Day(2030, 1, 1))) {
        days.add(anchored.next(days.last));
      }
      for (var day = start; day.isBefore(Day(2029, 12, 1)); day = day.addDays(5)) {
        expect(
          anchored.onOrAfter(start, day),
          days.firstWhere((d) => !d.isBefore(day)),
          reason: '${rule.encode()} from ${day.iso}',
        );
      }
      expect(anchored.onOrAfter(start, start.addDays(-400)), start);
    }
  });

  test('rules survive storage and reject nonsense', () {
    for (final rule in const [
      Recurrence(unit: RecurrenceUnit.daily, interval: 4),
      Recurrence(unit: RecurrenceUnit.weekly, weekdays: {7, 1}),
      Recurrence(unit: RecurrenceUnit.monthly, interval: 2, anchorDay: 31),
      Recurrence(unit: RecurrenceUnit.yearly, anchorDay: 29),
      Recurrence(unit: RecurrenceUnit.monthly, monthWeekday: MonthWeekday(4, 7)),
      Recurrence(
        unit: RecurrenceUnit.monthly,
        interval: 3,
        monthWeekday: MonthWeekday(MonthWeekday.last, 1),
      ),
      Recurrence(unit: RecurrenceUnit.monthly, interval: 6, afterDone: true),
    ]) {
      expect(Recurrence.decode(rule.encode()), rule);
    }
    for (final raw in ['daily:0', 'monthly:1:w5.2', 'monthly:1:w2.8', 'daily:1::later']) {
      expect(() => Recurrence.decode(raw), throwsFormatException, reason: raw);
    }
    final weekly = const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {3}).encode();
    expect(() => Recurrence.decode(weekly.replaceFirst('3', '9')), throwsFormatException);
  });
}
