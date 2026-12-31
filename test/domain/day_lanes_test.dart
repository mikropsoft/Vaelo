import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/calendar/domain/agenda.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/calendar/domain/day_lanes.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

/// Where the blocks of a day go.
void main() {
  List<(int, int)> lanes(List<(int, int)> spans) => [
    for (final place in lanesFor([for (final (start, end) in spans) (start: start, end: end)]))
      (place.lane, place.lanes),
  ];

  test('what overlaps shares the width, the rest has all of it', () {
    expect(lanes([]), isEmpty);
    expect(lanes([(60, 120), (120, 180)]), [(0, 1), (0, 1)]);
    expect(lanes([(60, 120), (90, 180), (200, 260)]), [(0, 2), (1, 2), (0, 1)]);
  });

  test('a place that became free is used again', () {
    // The third one fits below the first, and all three belong together.
    expect(lanes([(60, 120), (60, 300), (120, 180)]), [(0, 2), (1, 2), (0, 2)]);
    expect(lanes([(0, 90), (30, 60), (45, 100), (70, 80)]), [(0, 3), (1, 3), (2, 3), (1, 3)]);
  });

  test('a task takes as long as it is planned to', () {
    final day = Day(2026, 7, 21);
    DaySpan? span({int? at, int? planned}) => spanOn(
      TaskAgenda(
        TaskItem(
          task: Task(
            id: 1,
            title: 'Paint',
            description: '',
            priority: TaskPriority.none,
            categoryId: null,
            goalId: null,
            dueDay: day,
            dueMinutes: at,
            reminderOffset: null,
            recurrence: null,
            seriesDay: null,
            plannedMinutes: planned,
            completedAt: null,
            completedDay: null,
            spawnedFromId: null,
            sortOrder: 0,
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
          ),
        ),
        at,
      ),
      day,
    );
    expect(span(at: 600, planned: 90), (start: 600, end: 690));
    expect(span(at: 600), (start: 600, end: 600));
    expect(span(at: 1420, planned: 90), (start: 1420, end: Day.minutes));
    expect(span(planned: 90), isNull);
  });

  group('an event', () {
    final first = Day(2026, 7, 21);
    DaySpan? on(int offset, {int? start, int? end, int days = 0}) => spanOn(
      EventAgenda(
        EventDate(
          CalendarEvent(
            id: 1,
            title: 'Trip',
            description: '',
            location: '',
            startDay: first,
            endDay: first.addDays(days),
            startMinutes: start,
            endMinutes: end,
            hue: Hue.sky,
            reminderOffset: null,
            recurrence: null,
            untilDay: null,
            skippedDays: const {},
            createdAt: DateTime(2026),
          ),
          first,
        ),
        start,
      ),
      first.addDays(offset),
    );

    test('takes its part of every day it touches', () {
      expect(on(0, start: 600, end: 660), (start: 600, end: 660));
      expect(on(0, start: 600), (start: 600, end: 600));
      expect(on(0), isNull);
      expect(on(0, start: 1320, end: 120, days: 2), (start: 1320, end: Day.minutes));
      expect(on(1, start: 1320, end: 120, days: 2), isNull, reason: 'the whole day');
      expect(on(2, start: 1320, end: 120, days: 2), (start: 0, end: 120));
    });
  });
}
