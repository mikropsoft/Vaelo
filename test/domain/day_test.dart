import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';

void main() {
  test('a day survives the round trip through text', () {
    for (final iso in ['2024-02-29', '2026-12-31', '1999-01-01']) {
      expect(Day.parse(iso).iso, iso);
    }
    expect(Day.tryParse('2026-02-30'), isNull);
    expect(Day.tryParse('soon'), isNull);
    expect(() => Day.parse('2026-2-3'), throwsFormatException);
  });

  test('counting days ignores daylight saving time', () {
    var day = Day(2026, 3, 1);
    for (var i = 0; i < 365; i++) {
      final next = day.addDays(1);
      expect(next.difference(day), 1);
      expect(next.at(0).hour, 0);
      day = next;
    }
    expect(day, Day(2027, 3, 1));
  });

  test('months clamp to their last day and return to the anchor', () {
    final january = Day(2026, 1, 31);
    expect(january.addMonths(1), Day(2026, 2, 28));
    expect(january.addMonths(2), Day(2026, 3, 31));
    expect(Day(2026, 2, 28).addMonths(1, anchor: 31), Day(2026, 3, 31));
    expect(Day(2024, 2, 29).addMonths(12), Day(2025, 2, 28));
    expect(Day(2026, 11, 15).addMonths(3), Day(2027, 2, 15));
  });

  test('weeks begin on Monday', () {
    expect(Day(2026, 3, 15).startOfWeek(), Day(2026, 3, 9));
    expect(Day(2026, 3, 9).startOfWeek(), Day(2026, 3, 9));
    final week = DayRange.week(Day(2026, 3, 11));
    expect(week.days.length, 7);
    expect(week.contains(Day(2026, 3, 15)), isTrue);
    expect(week.contains(Day(2026, 3, 16)), isFalse);
  });

  test('a month range covers exactly its days', () {
    final february = DayRange.month(Day(2024, 2, 10));
    expect(february.start, Day(2024, 2, 1));
    expect(february.end, Day(2024, 2, 29));
  });
}
