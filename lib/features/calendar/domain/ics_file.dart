import 'dart:math' as math;

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/domain/reminders.dart';
import '../../tasks/domain/task.dart';
import 'calendar_event.dart';
import 'ics.dart';

/// What a calendar file holds.
class IcsFile {
  const IcsFile({this.events = const [], this.tasks = const []});

  final List<IcsEvent> events;
  final List<IcsTask> tasks;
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

/// An open task from a calendar file, together with its steps.
class IcsTask {
  const IcsTask(this.draft, {this.simplified = false});

  final TaskDraft draft;

  /// The same as in [IcsEvent].
  final bool simplified;
}

/// Translates a time in a named zone to the clock of this phone. Null for a
/// zone that is not known.
typedef ZoneClock = DateTime? Function(DateTime time, String zone);

/// Reads the events and open tasks of [raw]. Null if it is not a calendar file;
/// entries that make no sense are left out. [allDayMinutes] is the same as in
/// [writeIcs].
IcsFile? readIcs(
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
  final todos = <_Entry>[];
  final open = <String>[];

  /// The entry that is being read, if any.
  _Entry? current() => switch (open.where(const {'VEVENT', 'VTODO'}.contains).lastOrNull) {
    'VEVENT' => entries.last,
    'VTODO' => todos.last,
    _ => null,
  };
  for (final line in lines) {
    final field = _Field.parse(line);
    if (field == null) continue;
    switch (field.name) {
      case 'BEGIN':
        open.add(field.value.trim().toUpperCase());
        if (open.last == 'VEVENT') entries.add(_Entry());
        if (open.last == 'VTODO') todos.add(_Entry());
      case 'END':
        if (open.isNotEmpty) open.removeLast();
      case 'TRIGGER' when open.lastOrNull == 'VALARM':
        current()?.alarms.add(field);
      default:
        if (const {'VEVENT', 'VTODO'}.contains(open.lastOrNull)) current()!.fields.add(field);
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
  return IcsFile(
    events: [
      for (final entry in entries)
        if (entry.status != 'CANCELLED')
          ?entry.event(clock, hue, allDayMinutes, changed[entry.id] ?? const {}),
    ],
    tasks: _tasks(todos, clock, allDayMinutes),
  );
}

/// Tasks below others become their steps, however deep they are. What is done
/// or called off is over, and its steps with it.
List<IcsTask> _tasks(List<_Entry> todos, ZoneClock clock, int allDayMinutes) {
  final byId = {
    for (final todo in todos)
      if (todo.id.isNotEmpty) todo.id: todo,
  };
  _Entry topOf(_Entry todo) {
    final seen = {todo};
    for (var top = todo; ;) {
      final above = byId[top.parent];
      if (above == null) return top;
      // Two that are each below the other stand on their own.
      if (!seen.add(above)) return todo;
      top = above;
    }
  }

  final steps = <_Entry, List<SubtaskDraft>>{};
  for (final todo in todos) {
    final top = topOf(todo);
    if (top == todo || todo.status == 'CANCELLED') continue;
    final title = todo.title;
    if (title.isNotEmpty) {
      (steps[top] ??= []).add(SubtaskDraft(title: title, done: todo.isDone));
    }
  }
  return [
    for (final todo in todos)
      if (!todo.isDone && todo.status != 'CANCELLED' && topOf(todo) == todo)
        ?todo.task(clock, allDayMinutes, steps[todo] ?? const []),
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

  String get text => _plain(value);

  /// The same for a list of texts, with a comma between them.
  Iterable<String> get texts =>
      RegExp(r'(?:\\.|[^,\\])+').allMatches(value).map((match) => _plain(match[0]!));

  static String _plain(String raw) => raw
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

  int since(_Moment other) => _total - other._total;

  _Moment plus(int more) {
    final total = _total + more;
    return _Moment(day.addDays((total / 1440).floor() - day.epoch), total % 1440);
  }
}

class _Entry {
  final fields = <_Field>[];
  final alarms = <_Field>[];

  _Field? operator [](String name) => fields.where((f) => f.name == name).firstOrNull;
  String get id => this['UID']?.value.trim() ?? '';
  String? get status => this['STATUS']?.value.trim().toUpperCase();
  String get title => _cut(this['SUMMARY']?.text ?? '', _longestTitle);
  String get description => _cut(this['DESCRIPTION']?.text ?? '', _longestText);

  bool get isDone =>
      status == 'COMPLETED' ||
      this['COMPLETED'] != null ||
      this['PERCENT-COMPLETE']?.value.trim() == '100';

  /// The entry this one is a part of.
  String? get parent => fields
      .where(
        (f) =>
            f.name == 'RELATED-TO' &&
            (f.options['RELTYPE'] ?? 'PARENT').toUpperCase() == 'PARENT',
      )
      .firstOrNull
      ?.value
      .trim();

  static const _longestText = 2000;
  static const _longestTitle = 120;

  IcsEvent? event(ZoneClock clock, Hue hue, int allDayMinutes, Set<Day> changed) {
    final startField = this['DTSTART'];
    final start = startField == null ? null : _Moment.parse(startField, clock);
    if (start == null || title.isEmpty) return null;
    var (endDay, endMinutes) = _end(start, clock);
    if (endDay.isBefore(start.day)) (endDay, endMinutes) = (start.day, start.minutes);

    // A changed date of a series stands on its own.
    final ruleField = this['RECURRENCE-ID'] == null ? this['RRULE'] : null;
    final rule = ruleField == null ? null : _Rule.parse(ruleField.value, start, clock);
    final reminders = _reminders(
      start,
      _Moment(endDay, endMinutes),
      clock,
      start.minutes == null ? allDayMinutes : null,
    );
    return IcsEvent(
      EventDraft(
        title: title,
        description: description,
        location: _cut(this['LOCATION']?.text ?? '', _longestTitle),
        startDay: start.day,
        endDay: endDay,
        startMinutes: start.minutes,
        endMinutes: start.minutes == null ? null : endMinutes,
        hue: hue,
        reminderOffset: reminders.firstOrNull,
        extraReminders: reminders.skip(1).toList(),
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

  IcsTask? task(ZoneClock clock, int allDayMinutes, List<SubtaskDraft> steps) {
    if (title.isEmpty) return null;
    final startField = this['DTSTART'];
    final start = startField == null ? null : _Moment.parse(startField, clock);
    final dueField = this['DUE'];
    final due = dueField != null
        ? _Moment.parse(dueField, clock)
        : switch (this['DURATION']) {
            final duration? when start != null => start.plus(_minutesOf(duration.value) ?? 0),
            _ => start,
          };
    final ruleField = due == null ? null : this['RRULE'];
    final rule = ruleField == null ? null : _Rule.parse(ruleField.value, due!, clock);
    final reminders = due == null
        ? const <int>[]
        : _reminders(due, due, clock, due.minutes == null ? allDayMinutes : null, begin: start);
    return IcsTask(
      TaskDraft(
        title: title,
        description: description,
        priority: switch (int.tryParse(this['PRIORITY']?.value.trim() ?? '') ?? 0) {
          >= 1 && <= 4 => TaskPriority.high,
          5 => TaskPriority.medium,
          >= 6 && <= 9 => TaskPriority.low,
          _ => TaskPriority.none,
        },
        dueDay: due?.day,
        dueMinutes: due?.minutes,
        reminderOffset: reminders.firstOrNull,
        extraReminders: reminders.skip(1).toList(),
        recurrence: rule?.recurrence,
        untilDay: rule?.until,
        subtasks: steps,
        tags: {
          for (final field in fields.where((f) => f.name == 'CATEGORIES'))
            for (final name in field.texts)
              if (name.isNotEmpty) _cut(name, _longestTag),
        }.toList(),
      ),
      simplified: ruleField != null && rule?.recurrence == null,
    );
  }

  static const _longestTag = 30;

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

  /// Minutes before [anchor], or before [allDayMinutes] on its day. Alarms later
  /// than that are not kept, except on the day itself if there is no time.
  List<int> _reminders(
    _Moment anchor,
    _Moment end,
    ZoneClock clock,
    int? allDayMinutes, {
    _Moment? begin,
  }) {
    final found = <int>{};
    for (final trigger in alarms) {
      final int after;
      if (trigger.options['VALUE']?.toUpperCase() == 'DATE-TIME') {
        final moment = _Moment.parse(trigger, clock);
        if (moment == null) continue;
        after = moment.since(anchor);
      } else {
        final minutes = _minutesOf(trigger.value);
        if (minutes == null) continue;
        final from = trigger.options['RELATED']?.toUpperCase() == 'END' ? end : begin ?? anchor;
        after = minutes + from.since(anchor);
      }
      if (allDayMinutes == null) {
        if (after <= 0) found.add(-after);
      } else if (after < 1440) {
        found.add(math.max(0, allDayMinutes - after));
      }
    }
    return found.take(mostReminders).toList();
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
    final weekday = icsWeekdays.indexOf(match[2]!) + 1;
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
      final weekdays = {
        for (final day in days ?? const <String>[]) icsWeekdays.indexOf(day) + 1,
      };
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
