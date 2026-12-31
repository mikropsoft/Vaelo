import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/domain/tag.dart';
import 'package:vaelo/features/calendar/data/zone_clock.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/calendar/domain/ics.dart';
import 'package:vaelo/features/calendar/domain/ics_file.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

void main() {
  final start = Day(2026, 3, 9);
  CalendarEvent event({
    String title = 'Course',
    String description = '',
    Day? from,
    Day? to,
    int? startMinutes,
    int? endMinutes,
    int? reminder,
    Recurrence? rule,
    Day? until,
    Set<Day> skipped = const {},
  }) => CalendarEvent(
    id: 7,
    title: title,
    description: description,
    location: 'Room 1, left; upstairs',
    startDay: from ?? start,
    endDay: to ?? from ?? start,
    startMinutes: startMinutes,
    endMinutes: endMinutes,
    hue: Hue.sky,
    reminderOffset: reminder,
    recurrence: rule?.anchoredTo(from ?? start),
    untilDay: until,
    skippedDays: skipped,
    createdAt: DateTime.utc(2026, 3, 1),
  );
  String file(List<String> lines) =>
      ['BEGIN:VCALENDAR', 'VERSION:2.0', ...lines, 'END:VCALENDAR'].join('\r\n');
  List<String> entry(List<String> lines) => ['BEGIN:VEVENT', ...lines, 'END:VEVENT'];
  const morning = 9 * 60;
  List<IcsEvent> read(List<String> lines) =>
      readIcs(file(lines), clock: clockOfZone, allDayMinutes: morning)!.events;

  /// The days on which something from a file takes place.
  List<Day> datesOf(IcsEvent found, DayRange range) => event(
    from: found.draft.startDay,
    to: found.draft.endDay,
    startMinutes: found.draft.startMinutes,
    rule: found.draft.recurrence,
    until: found.draft.untilDay,
    skipped: found.skippedDays,
  ).within(range).map((date) => date.startDay).toList();

  test('events come back as they were written', () {
    final events = [
      event(
        title: r'Tea, cake; and \ more',
        description: 'First line\nsecond line ${'äöü漢字😀' * 20}',
        startMinutes: 23 * 60,
        endMinutes: 65,
        to: start.addDays(1),
        reminder: 15,
      ),
      event(from: Day(2026, 7, 1), to: Day(2026, 7, 3)),
      for (final reminder in [0, 1440, 10080]) event(from: Day(2026, 7, 4), reminder: reminder),
      event(
        from: Day(2026, 3, 10),
        rule: const Recurrence(
          unit: RecurrenceUnit.monthly,
          monthWeekday: MonthWeekday(2, DateTime.tuesday),
        ),
      ),
      event(
        from: Day(2026, 3, 27),
        startMinutes: 600,
        endMinutes: 660,
        rule: const Recurrence(
          unit: RecurrenceUnit.monthly,
          interval: 2,
          monthWeekday: MonthWeekday(MonthWeekday.last, DateTime.friday),
        ),
        skipped: {Day(2026, 5, 29)},
      ),
      event(
        startMinutes: 600,
        endMinutes: 660,
        rule: const Recurrence(unit: RecurrenceUnit.weekly, interval: 2, weekdays: {1, 4}),
        until: Day(2026, 6, 30),
        skipped: {Day(2026, 3, 12)},
      ),
      event(
        from: Day(2026, 1, 31),
        rule: const Recurrence(unit: RecurrenceUnit.monthly),
      ),
      event(
        from: Day(2024, 2, 29),
        rule: const Recurrence(unit: RecurrenceUnit.yearly),
      ),
      event(rule: const Recurrence(unit: RecurrenceUnit.daily, interval: 3)),
    ];
    final raw = writeIcs(events, now: DateTime.utc(2026, 3, 9, 8), allDayMinutes: morning);
    expect(raw.split('\r\n').map((line) => line.length), everyElement(lessThanOrEqualTo(75)));
    final back = readIcs(raw, clock: clockOfZone, allDayMinutes: morning)!.events;
    expect(back, hasLength(events.length));
    for (final (i, before) in events.indexed) {
      final after = back[i].draft;
      expect(after.title, before.title);
      expect(after.description, before.description);
      expect(after.location, before.location);
      expect((after.startDay, after.endDay), (before.startDay, before.endDay));
      expect((after.startMinutes, after.endMinutes), (before.startMinutes, before.endMinutes));
      expect(after.reminderOffset, before.reminderOffset);
      expect(after.recurrence, before.recurrence);
      expect(after.untilDay, before.untilDay);
      expect(back[i].skippedDays, before.skippedDays);
      expect(back[i].simplified, isFalse);
    }
  });

  test('the last day of short months is written the way other calendars read it', () {
    final raw = writeIcs(
      [
        event(
          from: Day(2026, 1, 31),
          rule: const Recurrence(unit: RecurrenceUnit.monthly),
        ),
      ],
      now: DateTime.utc(2026),
      allDayMinutes: morning,
    );
    expect(raw, contains('RRULE:FREQ=MONTHLY;BYMONTHDAY=28,29,30,31;BYSETPOS=-1\r\n'));
  });

  test('all-day events remind at the same moment in other calendars', () {
    String alarm(int reminder) => writeIcs(
      [event(reminder: reminder)],
      now: DateTime.utc(2026),
      allDayMinutes: morning,
    ).split('\r\n').firstWhere((line) => line.startsWith('TRIGGER'));
    // They count from midnight, and Vaelo reminds at nine.
    expect(alarm(0), 'TRIGGER:PT540M');
    expect(alarm(1440), 'TRIGGER:-PT900M');

    int? reminder(String trigger) => read(
      entry([
        'SUMMARY:A',
        'DTSTART;VALUE=DATE:20260309',
        'BEGIN:VALARM',
        'TRIGGER:$trigger',
        'END:VALARM',
      ]),
    ).single.draft.reminderOffset;
    expect(reminder('PT9H'), 0);
    expect(reminder('-PT15H'), 1440);
    expect(reminder('PT12H'), 0, reason: 'later on the day is as good as at nine');
    expect(reminder('P2D'), isNull, reason: 'long after it');
  });

  test('weekdays counted within a month are understood', () {
    Recurrence? rule(String date, String text) =>
        read(entry(['SUMMARY:A', 'DTSTART:${date}T100000', 'RRULE:$text']))
            .single
            .draft
            .recurrence;
    expect(
      rule('20260310', 'FREQ=MONTHLY;BYDAY=2TU')!.monthWeekday,
      const MonthWeekday(2, DateTime.tuesday),
    );
    expect(
      rule('20260327', 'FREQ=MONTHLY;INTERVAL=3;BYDAY=-1FR')!.monthWeekday,
      const MonthWeekday(MonthWeekday.last, DateTime.friday),
    );
  });

  test('times in other zones show what the clock of the phone will show', () {
    final [utc, berlin, unknown] = read([
      ...entry(['SUMMARY:A', 'DTSTART:20260709T100000Z']),
      ...entry(['SUMMARY:B', 'DTSTART;TZID=Europe/Berlin:20260709T120000', 'DURATION:PT90M']),
      ...entry(['SUMMARY:C', 'DTSTART;TZID="My zone":20260709T120000']),
    ]);
    final expected = DateTime.utc(2026, 7, 9, 10).toLocal();
    final minutes = expected.hour * 60 + expected.minute;
    expect((utc.draft.startDay, utc.draft.startMinutes), (Day.of(expected), minutes));
    expect((berlin.draft.startDay, berlin.draft.startMinutes), (Day.of(expected), minutes));
    final end = DateTime.utc(2026, 7, 9, 11, 30).toLocal();
    expect(berlin.draft.endMinutes, end.hour * 60 + end.minute);
    expect(unknown.draft.startMinutes, 720, reason: 'better the written time than none');
  });

  test('a series ends where its file says', () {
    final year = DayRange(start, start.addDays(365));
    final found = read([
      ...entry(['SUMMARY:A', 'DTSTART:20260309T100000', 'RRULE:FREQ=DAILY;COUNT=5']),
      ...entry([
        'SUMMARY:B',
        'DTSTART:20260309T100000',
        'RRULE:FREQ=DAILY;UNTIL=20260311T095900',
      ]),
      ...entry([
        'SUMMARY:C',
        'DTSTART;VALUE=DATE:20260309',
        'RRULE:FREQ=DAILY;BYDAY=MO,TU,WE,TH,FR;UNTIL=20260316',
        'EXDATE;VALUE=DATE:20260311,20260312',
      ]),
    ]);
    expect(datesOf(found[0], year).last, Day(2026, 3, 13));
    expect(datesOf(found[1], year).last, Day(2026, 3, 10));
    expect(datesOf(found[2], year), [
      Day(2026, 3, 9), Day(2026, 3, 10), Day(2026, 3, 13), Day(2026, 3, 16), //
    ]);
  });

  test('changed and cancelled dates leave their series', () {
    const id = 'UID:abc';
    final found = read([
      ...entry([id, 'SUMMARY:Team', 'DTSTART:20260309T100000', 'RRULE:FREQ=WEEKLY;COUNT=4']),
      ...entry([
        id,
        'SUMMARY:Team, later',
        'RECURRENCE-ID:20260316T100000',
        'DTSTART:20260317T150000',
      ]),
      ...entry([
        id,
        'SUMMARY:Team',
        'STATUS:CANCELLED',
        'RECURRENCE-ID:20260323T100000',
        'DTSTART:20260323T100000',
      ]),
    ]);
    expect(found, hasLength(2));
    expect(datesOf(found.first, DayRange(start, start.addDays(100))), [
      Day(2026, 3, 9),
      Day(2026, 3, 30),
    ]);
    expect(found.last.draft.recurrence, isNull);
    expect(found.last.draft.startDay, Day(2026, 3, 17));
  });

  test('what Vaelo cannot repeat keeps its first date and says so', () {
    for (final rule in [
      'FREQ=MONTHLY;BYDAY=2TU',
      'FREQ=MONTHLY;BYDAY=2MO,4MO',
      'FREQ=HOURLY',
      'FREQ=YEARLY;BYMONTH=1,7',
      'FREQ=WEEKLY;BYDAY=XX',
      'FREQ=DAILY;INTERVAL=0',
      'FREQ=MONTHLY;BYMONTHDAY=3',
      'nonsense',
    ]) {
      final found = read(entry(['SUMMARY:A', 'DTSTART:20260309T100000', 'RRULE:$rule'])).single;
      expect(found.simplified, isTrue, reason: rule);
      expect(found.draft.recurrence, isNull, reason: rule);
      expect(found.draft.startDay, start);
    }
  });

  test('damaged entries are left out and other files are refused', () {
    IcsEvent? none(String raw) =>
        readIcs(raw, clock: clockOfZone, allDayMinutes: morning)?.events.firstOrNull;
    expect(none('{"app": "vaelo"}'), isNull);
    expect(none(''), isNull);
    final found = read([
      ...entry(['SUMMARY:No start']),
      ...entry(['DTSTART:20260309T100000']),
      ...entry(['SUMMARY:Bad day', 'DTSTART:20260230T100000']),
      ...entry(['SUMMARY:Bad hour', 'DTSTART:20260309T250000']),
      ...entry(['SUMMARY:Backwards', 'DTSTART:20260309T100000', 'DTEND:20260301T100000']),
      'BEGIN:VTODO', 'SUMMARY:Not an event', 'END:VTODO', //
    ]);
    expect(found.map((e) => e.draft.title), ['Backwards']);
    expect(found.single.draft.endDay, start);
  });

  test('several reminders come along, in whatever way they are written', () {
    final found = read(
      entry([
        'SUMMARY:Flight',
        'DTSTART:20260309T120000',
        'DTEND:20260309T140000',
        for (final trigger in [
          'TRIGGER:-PT30M',
          'TRIGGER:-P1D',
          'TRIGGER;RELATED=END:-PT3H',
          'TRIGGER;VALUE=DATE-TIME:20260309T100000',
          'TRIGGER:-PT30M',
          'TRIGGER:PT10M',
        ]) ...['BEGIN:VALARM', 'ACTION:DISPLAY', trigger, 'END:VALARM'],
      ]),
    ).single.draft;
    expect([found.reminderOffset, ...found.extraReminders], [30, 1440, 60, 120]);
  });

  group('tasks', () {
    Task task({
      int id = 1,
      String title = 'Water the plants',
      TaskPriority priority = TaskPriority.none,
      Day? due,
      int? minutes,
      List<int> reminders = const [],
      Recurrence? rule,
      Day? until,
      int? times,
    }) => Task(
      id: id,
      title: title,
      description: 'With care, slowly',
      priority: priority,
      categoryId: null,
      goalId: null,
      dueDay: due,
      dueMinutes: minutes,
      reminderOffset: reminders.firstOrNull,
      extraReminders: reminders.skip(1).toList(),
      recurrence: rule,
      untilDay: until,
      timesLeft: times,
      seriesDay: null,
      completedAt: null,
      completedDay: null,
      spawnedFromId: null,
      sortOrder: 0,
      createdAt: DateTime.utc(2026, 3),
      updatedAt: DateTime.utc(2026, 3),
    );
    Subtask step(int id, String title, {bool done = false}) =>
        Subtask(id: id, taskId: 1, title: title, done: done, sortOrder: id);

    test('come back as they were written, with steps and tags', () {
      const weekly = Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1, 4});
      final items = [
        TaskItem(
          task: task(
            priority: TaskPriority.high,
            due: start,
            minutes: 600,
            reminders: [0, 60, 1440],
            rule: weekly,
            until: Day(2026, 6, 1),
          ),
          subtasks: [step(1, 'Balcony', done: true), step(2, 'Kitchen; window')],
          tags: const [
            Tag(id: 1, name: 'home'),
            Tag(id: 2, name: 'a, b'),
          ],
        ),
        TaskItem(task: task(id: 2, title: 'Someday')),
        TaskItem(
          task: task(id: 3, priority: TaskPriority.low, due: start, reminders: [0, 1440]),
        ),
        TaskItem(
          task: task(id: 4, due: start, rule: weekly, times: 3),
        ),
      ];
      final raw = writeIcs(
        const [],
        tasks: items,
        now: DateTime.utc(2026, 3, 9),
        allDayMinutes: morning,
      );
      final file = readIcs(raw, clock: clockOfZone, allDayMinutes: morning)!;
      expect(file.events, isEmpty);
      final [first, second, third, fourth] = [for (final task in file.tasks) task.draft];
      expect((first.title, first.description), ('Water the plants', 'With care, slowly'));
      expect((first.priority, first.dueDay, first.dueMinutes), (TaskPriority.high, start, 600));
      expect([first.reminderOffset, ...first.extraReminders], [0, 60, 1440]);
      expect((first.recurrence, first.untilDay), (weekly, Day(2026, 6, 1)));
      expect(
        [for (final step in first.subtasks) (step.title, step.done)],
        [('Balcony', true), ('Kitchen; window', false)],
      );
      expect(first.tags, ['home', 'a, b']);
      expect((second.title, second.dueDay), ('Someday', null));
      expect((third.priority, third.dueMinutes), (TaskPriority.low, null));
      expect([third.reminderOffset, ...third.extraReminders], [0, 1440]);
      expect(fourth.untilDay, Day(2026, 3, 16), reason: 'the third of Monday, Thursday, …');
    });

    test('from other apps: what is done stays away, a step below a step moves up', () {
      List<String> todo(List<String> lines) => ['BEGIN:VTODO', ...lines, 'END:VTODO'];
      final found = readIcs(
        file([
          ...todo(['UID:a', 'SUMMARY:Move', 'DUE;TZID=Europe/Berlin:20260309T100000']),
          ...todo(['UID:b', 'SUMMARY:Boxes', 'RELATED-TO:a', 'PERCENT-COMPLETE:100']),
          ...todo(['UID:c', 'SUMMARY:Tape', 'RELATED-TO;RELTYPE=PARENT:b']),
          ...todo(['UID:d', 'SUMMARY:Old', 'STATUS:COMPLETED']),
          ...todo(['UID:e', 'SUMMARY:Part of old', 'RELATED-TO:d']),
          ...todo(['UID:f', 'SUMMARY:Called off', 'STATUS:CANCELLED']),
          ...todo(['UID:g', 'SUMMARY:One', 'RELATED-TO:h', 'PRIORITY:3']),
          ...todo(['UID:h', 'SUMMARY:Other', 'RELATED-TO:g', 'DTSTART;VALUE=DATE:20260310']),
          ...todo(['UID:i', 'DUE:20260309T100000']),
        ]),
        clock: clockOfZone,
        allDayMinutes: morning,
      )!.tasks;
      expect([for (final task in found) task.draft.title], ['Move', 'One', 'Other']);
      expect(
        [for (final step in found.first.draft.subtasks) (step.title, step.done)],
        [('Boxes', true), ('Tape', false)],
      );
      expect(found[1].draft.priority, TaskPriority.high);
      expect(found[2].draft.dueDay, Day(2026, 3, 10));
    });
  });
}
