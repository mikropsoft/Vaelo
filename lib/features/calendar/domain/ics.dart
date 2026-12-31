import 'dart:convert';

import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../tasks/domain/task.dart';
import 'calendar_event.dart';

/// Writes the calendar files that other apps understand (RFC 5545).
///
/// Vaelo keeps the time as it stands on the clock, without a zone. Files are
/// written the same way, and times with a zone are translated when reading.

const icsWeekdays = ['MO', 'TU', 'WE', 'TH', 'FR', 'SA', 'SU'];

/// [allDayMinutes] is when things without a time remind on their day. Other
/// apps count from midnight, so the files have to as well.
String writeIcs(
  Iterable<CalendarEvent> events, {
  Iterable<TaskItem> tasks = const [],
  required DateTime now,
  required int allDayMinutes,
}) {
  final lines = [
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//Vaelo//Vaelo//EN',
    'CALSCALE:GREGORIAN',
    for (final event in events) ..._event(event, _utc(now), allDayMinutes),
    for (final task in tasks) ..._task(task, _utc(now), allDayMinutes),
    'END:VCALENDAR',
  ];
  return lines.map((line) => '${_fold(line)}\r\n').join();
}

String _at(Day day, int minutes) =>
    '${_date(day)}T${_two(minutes ~/ 60)}${_two(minutes % 60)}00';

/// `DUE:20260309T090000`, or only the day without [minutes].
String _moment(String field, Day day, int? minutes) =>
    minutes == null ? '$field;VALUE=DATE:${_date(day)}' : '$field:${_at(day, minutes)}';

Iterable<String> _event(CalendarEvent event, String stamp, int allDayMinutes) sync* {
  yield 'BEGIN:VEVENT';
  yield 'UID:${event.id}-${event.createdAt.millisecondsSinceEpoch}@vaelo';
  yield 'DTSTAMP:$stamp';
  final start = event.startMinutes;
  yield _moment('DTSTART', event.startDay, start);
  // For whole days the end is the first one that is free again.
  yield start == null
      ? _moment('DTEND', event.endDay.addDays(1), null)
      : _moment('DTEND', event.endDay, event.endMinutes ?? start);
  if (event.recurrence case final rule?) {
    yield 'RRULE:${_rule(rule, event.startDay)}${_until(event.untilDay, start)}';
    for (final day in event.skippedDays.toList()..sort()) {
      yield _moment('EXDATE', day, start);
    }
  }
  yield 'SUMMARY:${_escape(event.title)}';
  if (event.description.isNotEmpty) yield 'DESCRIPTION:${_escape(event.description)}';
  if (event.location.isNotEmpty) yield 'LOCATION:${_escape(event.location)}';
  yield* _alarms(event.reminders, event.title, start == null ? allDayMinutes : 0);
  yield 'END:VEVENT';
}

String _until(Day? day, int? minutes) => switch (day) {
  null => '',
  final day => ';UNTIL=${minutes == null ? _date(day) : _at(day, 1439)}',
};

/// [end] counts from the end, as a task is reminded of its due date.
Iterable<String> _alarms(
  Iterable<int> offsets,
  String title,
  int from, {
  bool end = false,
}) sync* {
  for (final offset in offsets) {
    final after = from - offset;
    yield 'BEGIN:VALARM';
    yield 'ACTION:DISPLAY';
    yield 'DESCRIPTION:${_escape(title)}';
    yield 'TRIGGER${end ? ';RELATED=END' : ''}:${after > 0 ? '' : '-'}PT${after.abs()}M';
    yield 'END:VALARM';
  }
}

/// A task, and its steps as tasks below it.
Iterable<String> _task(TaskItem item, String stamp, int allDayMinutes) sync* {
  final task = item.task;
  final id = 'task-${task.id}-${task.createdAt.millisecondsSinceEpoch}@vaelo';
  yield 'BEGIN:VTODO';
  yield 'UID:$id';
  yield 'DTSTAMP:$stamp';
  if (task.dueDay case final due?) {
    final minutes = task.dueMinutes;
    // Rules count from a beginning. One that waits for the task to be done is
    // nothing other apps know.
    if (task.recurrence case final rule? when !rule.afterDone) {
      yield _moment('DTSTART', due, minutes);
      final times = switch (task.timesLeft) {
        final times? when task.untilDay == null => ';COUNT=$times',
        _ => _until(task.untilDay, minutes),
      };
      yield 'RRULE:${_rule(rule, due)}$times';
    }
    yield _moment('DUE', due, minutes);
  }
  yield 'SUMMARY:${_escape(task.title)}';
  if (task.description.isNotEmpty) yield 'DESCRIPTION:${_escape(task.description)}';
  switch (task.priority) {
    case TaskPriority.none:
      break;
    case TaskPriority.low:
      yield 'PRIORITY:9';
    case TaskPriority.medium:
      yield 'PRIORITY:5';
    case TaskPriority.high:
      yield 'PRIORITY:1';
  }
  if (item.tags.isNotEmpty) {
    yield 'CATEGORIES:${item.tags.map((tag) => _escape(tag.name)).join(',')}';
  }
  yield 'STATUS:${task.isDone ? 'COMPLETED' : 'NEEDS-ACTION'}';
  yield* _alarms(
    task.reminders,
    task.title,
    task.dueMinutes == null ? allDayMinutes : 0,
    end: true,
  );
  yield 'END:VTODO';
  for (final step in item.subtasks) {
    yield 'BEGIN:VTODO';
    yield 'UID:step-${step.id}-$id';
    yield 'DTSTAMP:$stamp';
    yield 'SUMMARY:${_escape(step.title)}';
    yield 'RELATED-TO:$id';
    yield 'STATUS:${step.done ? 'COMPLETED' : 'NEEDS-ACTION'}';
    yield 'END:VTODO';
  }
}

String _rule(Recurrence rule, Day start) {
  final anchor = rule.anchorDay ?? start.day;
  // Vaelo takes the last day of a month that is too short; the file would
  // leave the month out unless it says so.
  final lateDay = [for (var day = 28; day <= anchor; day++) day].join(',');
  return [
    'FREQ=${rule.unit.name.toUpperCase()}',
    if (rule.interval > 1) 'INTERVAL=${rule.interval}',
    ...switch (rule.unit) {
      RecurrenceUnit.weekly when rule.weekdays.isNotEmpty => [
        'BYDAY=${(rule.weekdays.toList()..sort()).map((d) => icsWeekdays[d - 1]).join(',')}',
      ],
      RecurrenceUnit.monthly when rule.monthWeekday != null => [
        'BYDAY=${rule.monthWeekday!.nth}${icsWeekdays[rule.monthWeekday!.weekday - 1]}',
      ],
      RecurrenceUnit.monthly when anchor > 28 => ['BYMONTHDAY=$lateDay', 'BYSETPOS=-1'],
      RecurrenceUnit.monthly => ['BYMONTHDAY=$anchor'],
      RecurrenceUnit.yearly when start.month == 2 && anchor > 28 => [
        'BYMONTH=2',
        'BYMONTHDAY=28,29',
        'BYSETPOS=-1',
      ],
      _ => const <String>[],
    },
  ].join(';');
}

String _two(int n) => n.toString().padLeft(2, '0');
String _date(Day day) => day.iso.replaceAll('-', '');
String _utc(DateTime at) {
  final utc = at.toUtc();
  return '${_date(Day.of(utc))}T${_two(utc.hour)}${_two(utc.minute)}${_two(utc.second)}Z';
}

String _escape(String text) => text
    .replaceAll(r'\', r'\\')
    .replaceAll(';', r'\;')
    .replaceAll(',', r'\,')
    .replaceAll(RegExp(r'\r\n|\r|\n'), r'\n');

/// Lines are at most 75 bytes long. The rest goes on after a space.
String _fold(String line) {
  final out = StringBuffer();
  var used = 0;
  for (final rune in line.runes) {
    final char = String.fromCharCode(rune);
    final size = utf8.encode(char).length;
    if (used + size > 75) {
      out.write('\r\n ');
      used = 1;
    }
    out.write(char);
    used += size;
  }
  return '$out';
}
