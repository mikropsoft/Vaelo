import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/habits/domain/habit_math.dart';

final _today = Day(2026, 3, 11); // Wednesday

HabitProgress _progress(
  HabitSchedule schedule,
  Iterable<Day> done, {
  int target = 1,
  int count = 1,
  Day? start,
}) => HabitProgress(
  Habit(
    id: 1,
    name: 'Walk',
    description: '',
    categoryId: null,
    goalId: null,
    hue: Hue.leaf,
    icon: 'leaf',
    schedule: schedule,
    targetCount: target,
    startDay: start ?? _today.addDays(-60),
    reminderMinutes: null,
    archivedAt: null,
    sortOrder: 0,
    createdAt: DateTime.utc(2026),
  ),
  [
    for (final (i, day) in done.indexed)
      HabitLog(id: i, habitId: 1, day: day, count: count, loggedAt: DateTime.utc(2026)),
  ],
);

void main() {
  test('an open today does not break a daily streak', () {
    final yesterday = [for (var i = 1; i <= 5; i++) _today.addDays(-i)];
    expect(_progress(const HabitSchedule.daily(), yesterday).currentStreak(_today), 5);
    expect(
      _progress(const HabitSchedule.daily(), [...yesterday, _today]).currentStreak(_today),
      6,
    );
  });

  test('a missed day ends the streak but not the record', () {
    final days = [
      for (var i = 10; i <= 19; i++) _today.addDays(-i),
      _today.addDays(-1),
      _today.addDays(-2),
    ];
    final progress = _progress(const HabitSchedule.daily(), days);
    expect(progress.currentStreak(_today), 2);
    expect(progress.longestStreak(_today), 10);
    expect(progress.streakMilestones(_today).single.length, 7);
  });

  test('days off do not break a weekday schedule', () {
    // Mon, Wed, Fri; today is Wednesday.
    final days = [-2, -5, -7, -9, -12].map(_today.addDays);
    final progress = _progress(const HabitSchedule.onWeekdays({1, 3, 5}), days);
    expect(progress.currentStreak(_today), 5);
  });

  test('flexible habits count weeks', () {
    final monday = _today.startOfWeek();
    final days = [
      for (final week in [1, 2, 3])
        for (final d in [0, 2, 5]) monday.addDays(-7 * week + d),
      monday,
    ];
    final progress = _progress(const HabitSchedule.timesPerWeek(3), days);
    expect(progress.currentStreak(_today), 3);
    expect(progress.isRelevantOn(_today), isTrue);
    expect(progress.isScheduledOn(_today), isFalse);
  });

  test('a target of several times needs all of them', () {
    final half = _progress(const HabitSchedule.daily(), [_today], target: 6, count: 3);
    expect(half.isDoneOn(_today), isFalse);
    final full = _progress(const HabitSchedule.daily(), [_today], target: 6, count: 6);
    expect(full.isDoneOn(_today), isTrue);
  });

  test('success rates do not judge the future or an unfinished today', () {
    final week = DayRange.week(_today);
    final progress = _progress(const HabitSchedule.daily(), [_today.addDays(-2)]);
    final tally = progress.tally(week, _today);
    expect((tally.done, tally.expected), (1, 2));
    expect(progress.tally(DayRange.single(_today), _today).expected, 1);
    expect(progress.tally(DayRange.single(_today.addDays(1)), _today).rate, isNull);
  });

  test('nothing is expected before the start day', () {
    final progress = _progress(const HabitSchedule.daily(), [], start: _today.addDays(-1));
    expect(progress.tally(DayRange.week(_today), _today).expected, 1);
  });

  test('schedules survive storage', () {
    for (final schedule in const [
      HabitSchedule.daily(),
      HabitSchedule.onWeekdays({6, 2}),
      HabitSchedule.timesPerWeek(4),
      HabitSchedule.everyDays(3),
    ]) {
      expect(HabitSchedule.decode(schedule.encode()), schedule);
    }
    for (final broken in ['perWeek:0', 'interval:-1', 'weekdays:0,3', 'weekdays:x']) {
      expect(() => HabitSchedule.decode(broken), throwsFormatException, reason: broken);
    }
  });
}
