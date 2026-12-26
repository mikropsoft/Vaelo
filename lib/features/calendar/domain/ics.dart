import 'dart:convert';
import 'dart:math' as math;

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../tasks/domain/recurrence.dart';
import 'calendar_event.dart';

/// Reads and writes the calendar files that other apps understand (RFC 5545).
///
/// Vaelo keeps the time as it stands on the clock, without a zone. Files are
/// written the same way, and times with a zone are translated when reading.

const _weekdays = ['MO', 'TU', 'WE', 'TH', 'FR', 'SA', 'SU'];

/// [allDayMinutes] is when all-day events remind on their day. Other apps count
/// from midnight, so the files have to as well.
String writeIcs(
  Iterable<CalendarEvent> events, {
  required DateTime now,
  required int allDayMinutes,
}) {
  final lines = [
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//Vaelo//Vaelo//EN',
    'CALSCALE:GREGORIAN',
    for (final event in events) ..._event(event, _utc(now), allDayMinutes),
    'END:VCALENDAR',
  ];
  return lines.map((line) => '${_fold(line)}\r\n').join();
}

Iterable<String> _event(CalendarEvent event, String stamp, int allDayMinutes) sync* {
  String at(Day day, int minutes) =>
      '${_date(day)}T${_two(minutes ~/ 60)}${_two(minutes % 60)}00';
  yield 'BEGIN:VEVENT';
  yield 'UID:${event.id}-${event.createdAt.millisecondsSinceEpoch}@vaelo';
  yield 'DTSTAMP:$stamp';
  final start = event.startMinutes;
  if (start == null) {
    yield 'DTSTART;VALUE=DATE:${_date(event.startDay)}';
    // The end is the first day that is free again.
    yield 'DTEND;VALUE=DATE:${_date(event.endDay.addDays(1))}';
  } else {
    yield 'DTSTART:${at(event.startDay, start)}';
    yield 'DTEND:${at(event.endDay, event.endMinutes ?? start)}';
  }
  if (event.recurrence case final rule?) {
    final until = switch (event.untilDay) {
      null => '',
      final day => ';UNTIL=${start == null ? _date(day) : at(day, 1439)}',
    };
    yield 'RRULE:${_rule(rule, event.startDay)}$until';
    for (final day in event.skippedDays.toList()..sort()) {
      yield start == null ? 'EXDATE;VALUE=DATE:${_date(day)}' : 'EXDATE:${at(day, start)}';
    }
  }
  yield 'SUMMARY:${_escape(event.title)}';
  if (event.description.isNotEmpty) yield 'DESCRIPTION:${_escape(event.description)}';
  if (event.location.isNotEmpty) yield 'LOCATION:${_escape(event.location)}';
  if (event.reminderOffset case final offset?) {
    final after = (start == null ? allDayMinutes : 0) - offset;
    yield 'BEGIN:VALARM';
    yield 'ACTION:DISPLAY';
    yield 'DESCRIPTION:${_escape(event.title)}';
    yield 'TRIGGER:${after > 0 ? '' : '-'}PT${after.abs()}M';
    yield 'END:VALARM';
  }
  yield 'END:VEVENT';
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
        'BYDAY=${(rule.weekdays.toList()..sort()).map((d) => _weekdays[d - 1]).join(',')}',
      ],
      RecurrenceUnit.monthly when rule.monthWeekday != null => [
        'BYDAY=${rule.monthWeekday!.nth}${_weekdays[rule.monthWeekday!.weekday - 1]}',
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

/// An event from a calendar file.
class IcsEvent {
  const IcsEvent(this.draft, {this.skippedDays = const {}, this.simplified = false});

  final EventDraft draft;
  final Set<Day> skippedDays;

  /// It repeats in a way that Vaelo does not know, so only its first date is
  /// here.
  final bool simplified;
}

/// Translates a time in a named zone to the clock of this phone. Null for a
/// zone that is not known.
typedef ZoneClock = DateTime? Function(DateTime time, String zone);

/// Reads the events of [raw]. Null if it is not a calendar file; entries that
/// make no sense are left out. [allDayMinutes] is the same as in [writeIcs].
List<IcsEvent>? readIcs(
  String raw, {
  required ZoneClock clock,
  required int allDayMinutes,
  Hue hue = Hue.sky,
}) {
  final lines = raw
      .replaceAll(RegExp(r'\r\n|\r'), '\n')
      .replaceAll(RegExp(r'\n[ \t]'), '')
      .split('\n');
  if (!lines.any((line) => line.trim().toUpperCase() == 'BEGIN:VCALENDAR')) return null;
  final entries = <_Entry>[];
  final open = <String>[];
  for (final line in lines) {
    final field = _Field.parse(line);
    if (field == null) continue;
    switch (field.name) {
      case 'BEGIN':
        open.add(field.value.trim().toUpperCase());
        if (open.last == 'VEVENT') entries.add(_Entry());
      case 'END':
        if (open.isNotEmpty) open.removeLast();
      case 'TRIGGER' when open.lastOrNull == 'VALARM' && open.contains('VEVENT'):
        entries.last.alarm ??= field;
      default:
        if (open.lastOrNull == 'VEVENT') entries.last.fields.add(field);
    }
  }
  final changed = <String, Set<Day>>{};
  for (final entry in entries) {
    if (entry['RECURRENCE-ID'] case final field?) {
      if (_Moment.parse(field, clock) case final moment?) {
        (changed[entry.id] ??= {}).add(moment.day);
      }
    }
  }
  return [
    for (final entry in entries)
      if (entry['STATUS']?.value.trim().toUpperCase() != 'CANCELLED')
        ?entry.read(clock, hue, allDayMinutes, changed[entry.id] ?? const {}),
  ];
}

class _Field {
  const _Field(this.name, this.options, this.value);

  final String name;
  final Map<String, String> options;
  final String value;

  static final _option = RegExp(r';([^=;:]+)=("[^"]*"|[^;:]*)');
  static final _line = RegExp(r'^([A-Za-z0-9-]+)((?:;[^=;:]+=(?:"[^"]*"|[^;:]*))*):(.*)$');

  static _Field? parse(String line) {
    final match = _line.firstMatch(line);
    if (match == null) return null;
    return _Field(match[1]!.toUpperCase(), {
      for (final option in _option.allMatches(match[2]!))
        option[1]!.toUpperCase(): option[2]!.replaceAll('"', ''),
    }, match[3]!);
  }

  String get text => value
      .replaceAllMapped(
        RegExp(r'\\(.)'),
        (match) => switch (match[1]!) {
          'n' || 'N' => '\n',
          final char => char,
        },
      )
      .trim();
}

/// A day, with a time unless it stands for the whole day.
class _Moment {
  const _Moment(this.day, this.minutes);

  final Day day;
  final int? minutes;

  static final _pattern = RegExp(r'^(\d{4})(\d{2})(\d{2})(?:T(\d{2})(\d{2})(\d{2})?(Z)?)?$');

  static _Moment? parse(_Field field, ZoneClock clock) =>
      parseValue(field.value.trim(), field.options['TZID'], clock);

  static _Moment? parseValue(String value, String? zone, ZoneClock clock) {
    final match = _pattern.firstMatch(value);
    if (match == null) return null;
    int part(int group) => int.parse(match[group]!);
    final (year, month, day) = (part(1), part(2), part(3));
    if (month < 1 || month > 12 || day < 1 || DateTime(year, month, day).day != day) {
      return null;
    }
    if (match[4] == null) return _Moment(Day(year, month, day), null);
    final (hour, minute) = (part(4), part(5));
    if (hour > 23 || minute > 59) return null;
    final written = DateTime(year, month, day, hour, minute);
    final local = match[7] != null
        ? DateTime.utc(year, month, day, hour, minute).toLocal()
        : zone == null
        ? written
        : clock(written, zone) ?? written;
    return _Moment(Day.of(local), local.hour * 60 + local.minute);
  }

  int get _total => day.epoch * 1440 + (minutes ?? 0);

  _Moment plus(int more) {
    final total = _total + more;
    return _Moment(day.addDays((total / 1440).floor() - day.epoch), total % 1440);
  }
}

class _Entry {
  final fields = <_Field>[];
  _Field? alarm;

  _Field? operator [](String name) => fields.where((f) => f.name == name).firstOrNull;
  String get id => this['UID']?.value ?? '';

  static const _longestText = 2000;
  static const _longestTitle = 120;

  IcsEvent? read(ZoneClock clock, Hue hue, int allDayMinutes, Set<Day> changed) {
    final startField = this['DTSTART'];
    final start = startField == null ? null : _Moment.parse(startField, clock);
    final title = _cut(this['SUMMARY']?.text ?? '', _longestTitle);
    if (start == null || title.isEmpty) return null;
    var (endDay, endMinutes) = _end(start, clock);
    if (endDay.isBefore(start.day)) (endDay, endMinutes) = (start.day, start.minutes);

    // A changed date of a series stands on its own.
    final ruleField = this['RECURRENCE-ID'] == null ? this['RRULE'] : null;
    final rule = ruleField == null ? null : _Rule.parse(ruleField.value, start, clock);
    return IcsEvent(
      EventDraft(
        title: title,
        description: _cut(this['DESCRIPTION']?.text ?? '', _longestText),
        location: _cut(this['LOCATION']?.text ?? '', _longestTitle),
        startDay: start.day,
        endDay: endDay,
        startMinutes: start.minutes,
        endMinutes: start.minutes == null ? null : endMinutes,
        hue: hue,
        reminderOffset: _reminder(start.minutes == null ? allDayMinutes : null),
        recurrence: rule?.recurrence,
        untilDay: rule?.until,
      ),
      skippedDays: rule?.recurrence == null
          ? const {}
          : {
              ...changed,
              for (final field in fields.where((f) => f.name == 'EXDATE'))
                for (final value in field.value.split(','))
                  ?_Moment.parseValue(value.trim(), field.options['TZID'], clock)?.day,
            },
      simplified: ruleField != null && rule?.recurrence == null,
    );
  }

  static String _cut(String text, int length) =>
      text.runes.length <= length ? text : String.fromCharCodes(text.runes.take(length)).trim();

  (Day, int?) _end(_Moment start, ZoneClock clock) {
    final field = this['DTEND'];
    if (field != null) {
      final end = _Moment.parse(field, clock);
      if (end == null) return (start.day, start.minutes);
      if (start.minutes != null) return (end.day, end.minutes ?? start.minutes);
      return (end.day.isAfter(start.day) ? end.day.addDays(-1) : start.day, null);
    }
    final length = switch (this['DURATION']) {
      null => null,
      final duration => _minutesOf(duration.value),
    };
    if (length == null || length <= 0) return (start.day, start.minutes);
    if (start.minutes == null) return (start.day.addDays((length - 1) ~/ 1440), null);
    final end = start.plus(length);
    return (end.day, end.minutes);
  }

  /// Minutes before the start, or before [allDayMinutes] on the first day.
  /// Alarms later than that are not kept, except on the day of an all-day event.
  int? _reminder(int? allDayMinutes) {
    final trigger = alarm;
    if (trigger == null || trigger.options['RELATED'] == 'END') return null;
    final minutes = _minutesOf(trigger.value);
    if (minutes == null) return null;
    if (allDayMinutes == null) return minutes > 0 ? null : -minutes;
    return minutes >= 1440 ? null : math.max(0, allDayMinutes - minutes);
  }

  static final _duration = RegExp(
    r'^([+-])?P(?:(\d+)W)?(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?)?$',
  );

  static int? _minutesOf(String value) {
    final match = _duration.firstMatch(value.trim());
    if (match == null) return null;
    int part(int group) => int.parse(match[group] ?? '0');
    final minutes = part(2) * 10080 + part(3) * 1440 + part(4) * 60 + part(5);
    return match[1] == '-' ? -minutes : minutes;
  }
}

/// A rule for repeating. [recurrence] is null if Vaelo has nothing like it.
class _Rule {
  const _Rule(this.recurrence, this.until);

  final Recurrence? recurrence;
  final Day? until;

  static const _known = {
    'FREQ', 'INTERVAL', 'UNTIL', 'COUNT', 'WKST', //
    'BYDAY', 'BYMONTHDAY', 'BYMONTH', 'BYSETPOS',
  };

  static _Rule parse(String raw, _Moment start, ZoneClock clock) {
    const unknown = _Rule(null, null);
    final parts = <String, String>{};
    for (final part in raw.trim().toUpperCase().split(';')) {
      final cut = part.indexOf('=');
      if (cut > 0) parts[part.substring(0, cut)] = part.substring(cut + 1);
    }
    final unit = RecurrenceUnit.values.where((u) => u.name.toUpperCase() == parts['FREQ']);
    final interval = int.tryParse(parts['INTERVAL'] ?? '1') ?? 0;
    if (unit.isEmpty || interval < 1 || !parts.keys.every(_known.contains)) return unknown;
    final recurrence = _recurrence(unit.single, interval, parts, start.day);
    if (recurrence == null) return unknown;

    Day? until;
    if (parts['UNTIL'] case final value?) {
      final last = _Moment.parseValue(value, null, clock);
      if (last == null) return unknown;
      final (lastMinutes, startMinutes) = (last.minutes, start.minutes);
      final tooEarly =
          lastMinutes != null && startMinutes != null && lastMinutes < startMinutes;
      until = tooEarly ? last.day.addDays(-1) : last.day;
    } else if (parts['COUNT'] case final value?) {
      final count = int.tryParse(value) ?? 0;
      if (count < 1 || count > 10000) return unknown;
      until = start.day;
      for (var i = 1; i < count; i++) {
        until = recurrence.onOrAfter(start.day, until!.addDays(1));
      }
    }
    return _Rule(recurrence, until);
  }

  /// `2TU` or, with its number on its own, `TU` and `2`. -1 is the last one.
  static MonthWeekday? _monthWeekday(String day, String? position) {
    final match = RegExp(r'^([+-]?\d)?([A-Z]{2})$').firstMatch(day);
    if (match == null || (match[1] == null) == (position == null)) return null;
    final nth = int.tryParse(match[1] ?? position!);
    final weekday = _weekdays.indexOf(match[2]!) + 1;
    if (weekday == 0 || nth == null || nth != -1 && (nth < 1 || nth > 4)) return null;
    return MonthWeekday(nth, weekday);
  }

  static Recurrence? _recurrence(
    RecurrenceUnit unit,
    int interval,
    Map<String, String> parts,
    Day start,
  ) {
    final days = parts['BYDAY']?.split(',');
    final monthDays = parts['BYMONTHDAY']?.split(',').map(int.tryParse).toList();
    final month = parts['BYMONTH'];
    if (month != null && (unit != RecurrenceUnit.yearly || month != '${start.month}')) {
      return null;
    }
    if (unit == RecurrenceUnit.weekly) {
      final weekdays = {for (final day in days ?? const <String>[]) _weekdays.indexOf(day) + 1};
      if (weekdays.contains(0) || monthDays != null || parts.containsKey('BYSETPOS')) {
        return null;
      }
      // With a gap between the weeks it matters on which day they begin.
      if (interval > 1 && weekdays.length > 1 && (parts['WKST'] ?? 'MO') != 'MO') return null;
      return Recurrence(unit: unit, interval: interval, weekdays: weekdays);
    }
    if (unit == RecurrenceUnit.daily) {
      if (monthDays != null || parts.containsKey('BYSETPOS')) return null;
      if (days == null) return Recurrence(unit: unit, interval: interval);
      // Every day, but only from Monday to Friday: a week with five days.
      return interval == 1
          ? _recurrence(RecurrenceUnit.weekly, 1, {'BYDAY': parts['BYDAY']!}, start)
          : null;
    }
    if (days != null) {
      final weekday = unit == RecurrenceUnit.monthly && monthDays == null && days.length == 1
          ? _monthWeekday(days.single, parts['BYSETPOS'])
          : null;
      return weekday == null || !MonthWeekday.of(start).contains(weekday)
          ? null
          : Recurrence(unit: unit, interval: interval, monthWeekday: weekday);
    }
    final int anchor;
    if (monthDays == null) {
      if (parts.containsKey('BYSETPOS')) return null;
      anchor = start.day;
    } else if (monthDays.length == 1 && !parts.containsKey('BYSETPOS')) {
      final day = monthDays.single;
      if (day == -1) {
        anchor = 31;
      } else if (day == start.day) {
        anchor = day!;
      } else {
        return null;
      }
    } else {
      // The last one of these that the month has, as Vaelo writes it.
      final last = 27 + monthDays.length;
      if (parts['BYSETPOS'] != '-1' || last > 31) return null;
      for (final (i, day) in monthDays.indexed) {
        if (day != 28 + i) return null;
      }
      anchor = last;
    }
    return Recurrence(unit: unit, interval: interval, anchorDay: anchor);
  }
}
