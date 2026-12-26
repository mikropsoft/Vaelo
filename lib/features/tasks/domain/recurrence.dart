import '../../../core/domain/day.dart';

enum RecurrenceUnit { daily, weekly, monthly, yearly }

/// A weekday counted within its month, such as the second Tuesday or the last
/// Friday.
class MonthWeekday {
  const MonthWeekday(this.nth, this.weekday)
    : assert(nth == last || nth >= 1 && nth <= 4),
      assert(weekday >= 1 && weekday <= 7);

  /// Every way to count the weekday of [day]. The fifth one of a month is
  /// always the last, and so is the fourth of some.
  static List<MonthWeekday> of(Day day) {
    final nth = (day.day - 1) ~/ 7 + 1;
    final isLast = day.day + 7 > Day.daysInMonth(day.year, day.month);
    return [
      if (nth <= 4) MonthWeekday(nth, day.weekday),
      if (isLast) MonthWeekday(last, day.weekday),
    ];
  }

  static const last = -1;

  /// 1 to 4, or [last].
  final int nth;

  /// 1 for Monday.
  final int weekday;

  Day within(int year, int month) {
    if (nth == last) {
      final end = Day(year, month, Day.daysInMonth(year, month));
      return end.addDays(-((end.weekday - weekday + 7) % 7));
    }
    final first = Day(year, month, 1);
    return first.addDays((weekday - first.weekday + 7) % 7 + 7 * (nth - 1));
  }

  /// The same way of counting for another day.
  MonthWeekday movedTo(Day day) {
    final ways = of(day);
    return ways.where((way) => way.nth == nth).firstOrNull ?? ways.first;
  }

  @override
  bool operator ==(Object other) =>
      other is MonthWeekday && other.nth == nth && other.weekday == weekday;

  @override
  int get hashCode => Object.hash(nth, weekday);
}

/// How something repeats. Stored as compact text: `weekly:2:1,4` is every other
/// week on Monday and Thursday, `monthly:1:w2.2` the second Tuesday of every
/// month, and `daily:3::done` three days after it was done.
class Recurrence {
  const Recurrence({
    required this.unit,
    this.interval = 1,
    this.weekdays = const {},
    this.anchorDay,
    this.monthWeekday,
    this.afterDone = false,
  }) : assert(interval > 0);

  factory Recurrence.decode(String raw) {
    final parts = raw.split(':');
    final unit = RecurrenceUnit.values.byName(parts[0]);
    final interval = int.parse(parts[1]);
    if (interval < 1) throw FormatException('Invalid recurrence', raw);
    final extra = parts.length > 2 ? parts[2] : '';
    if (parts.length > 3) {
      if (parts[3] != _done) throw FormatException('Invalid recurrence', raw);
      return Recurrence(unit: unit, interval: interval, afterDone: true);
    }
    final weekdays = unit == RecurrenceUnit.weekly && extra.isNotEmpty
        ? extra.split(',').map(int.parse).toSet()
        : const <int>{};
    if (weekdays.any((d) => d < 1 || d > 7)) throw FormatException('Invalid recurrence', raw);
    return switch (unit) {
      RecurrenceUnit.weekly => Recurrence(unit: unit, interval: interval, weekdays: weekdays),
      RecurrenceUnit.monthly when extra.startsWith('w') => Recurrence(
        unit: unit,
        interval: interval,
        monthWeekday:
            _decodeWeekday(extra) ?? (throw FormatException('Invalid recurrence', raw)),
      ),
      RecurrenceUnit.monthly || RecurrenceUnit.yearly => Recurrence(
        unit: unit,
        interval: interval,
        anchorDay: int.tryParse(extra),
      ),
      RecurrenceUnit.daily => Recurrence(unit: unit, interval: interval),
    };
  }

  static const _done = 'done';
  static final _monthWeekday = RegExp(r'^w(-1|[1-4])\.([1-7])$');

  static MonthWeekday? _decodeWeekday(String text) => switch (_monthWeekday.firstMatch(text)) {
    null => null,
    final match => MonthWeekday(int.parse(match[1]!), int.parse(match[2]!)),
  };

  final RecurrenceUnit unit;
  final int interval;
  final Set<int> weekdays;

  /// Day of month the rule was created on, so "the 31st" survives February.
  final int? anchorDay;

  /// Takes the place of [anchorDay] for months that go by weekdays.
  final MonthWeekday? monthWeekday;

  /// Whether the next date is counted from the day it was done, and not from
  /// the day it was due. Only tasks can be done.
  final bool afterDone;

  String encode() {
    final extra = switch (unit) {
      _ when afterDone => ':$_done',
      RecurrenceUnit.weekly => (weekdays.toList()..sort()).join(','),
      RecurrenceUnit.monthly when monthWeekday != null =>
        'w${monthWeekday!.nth}.${monthWeekday!.weekday}',
      RecurrenceUnit.monthly || RecurrenceUnit.yearly => anchorDay?.toString() ?? '',
      RecurrenceUnit.daily => '',
    };
    return '${unit.name}:$interval${extra.isEmpty ? '' : ':$extra'}';
  }

  /// First occurrence strictly after [from].
  Day next(Day from) {
    switch (unit) {
      case RecurrenceUnit.daily:
        return from.addDays(interval);
      case RecurrenceUnit.weekly:
        if (weekdays.isEmpty) return from.addDays(7 * interval);
        final weekStart = from.startOfWeek();
        final sorted = weekdays.toList()..sort();
        for (final weekday in sorted) {
          if (weekday > from.weekday) return weekStart.addDays(weekday - 1);
        }
        return weekStart.addDays(7 * interval + sorted.first - 1);
      case RecurrenceUnit.monthly when monthWeekday != null:
        return _weekdayIn(from, interval);
      case RecurrenceUnit.monthly:
        return from.addMonths(interval, anchor: anchorDay);
      case RecurrenceUnit.yearly:
        return from.addMonths(12 * interval, anchor: anchorDay);
    }
  }

  /// The chosen weekday of the month that is [months] after the one of [day].
  Day _weekdayIn(Day day, int months) {
    final month = day.startOfMonth.addMonths(months);
    return monthWeekday!.within(month.year, month.month);
  }

  /// The first occurrence on or after [day] of a series that began on [start].
  Day onOrAfter(Day start, Day day) {
    if (!day.isAfter(start)) return start;
    switch (unit) {
      case RecurrenceUnit.daily:
        final gap = day.difference(start) % interval;
        return gap == 0 ? day : day.addDays(interval - gap);
      case RecurrenceUnit.weekly:
        final wanted = weekdays.isEmpty ? {start.weekday} : weekdays;
        final firstWeek = start.startOfWeek();
        var candidate = day;
        while (true) {
          final week = candidate.startOfWeek();
          final skipped = week.difference(firstWeek) ~/ 7 % interval;
          if (skipped > 0) {
            candidate = week.addDays((interval - skipped) * 7);
          } else if (wanted.contains(candidate.weekday)) {
            return candidate;
          } else {
            candidate = candidate.addDays(1);
          }
        }
      case RecurrenceUnit.monthly || RecurrenceUnit.yearly:
        final step = _months;
        for (var turn = monthsBetween(start, day) ~/ step; ; turn++) {
          final candidate = monthWeekday == null
              ? start.addMonths(turn * step, anchor: anchorDay ?? start.day)
              : _weekdayIn(start, turn * step);
          if (!candidate.isBefore(day)) return candidate;
        }
    }
  }

  int get _months => unit == RecurrenceUnit.yearly ? 12 * interval : interval;

  /// The occurrence to create once the one due on [due] is completed on
  /// [today]. Occurrences missed in the meantime are skipped. [series] is the
  /// day the occurrence stood for before it was moved to [due].
  Day nextAfterCompletion({required Day due, required Day today, Day? series}) {
    if (afterDone) return next(today);
    var candidate = next(series ?? due);
    while (candidate.isBefore(today) || !candidate.isAfter(due)) {
      candidate = next(candidate);
    }
    return candidate;
  }

  /// The same rhythm for a series that begins on [day].
  Recurrence anchoredTo(Day day) => switch (unit) {
    _ when afterDone => this,
    RecurrenceUnit.monthly when monthWeekday != null => Recurrence(
      unit: unit,
      interval: interval,
      monthWeekday: monthWeekday!.movedTo(day),
    ),
    RecurrenceUnit.monthly ||
    RecurrenceUnit.yearly => Recurrence(unit: unit, interval: interval, anchorDay: day.day),
    _ => this,
  };

  /// Without the day it is anchored to, as it is when it has just been chosen.
  Recurrence get plain => anchorDay == null ? this : Recurrence(unit: unit, interval: interval);

  /// The same rhythm after its date on [from] was moved to [to].
  Recurrence movedAlong(Day from, Day to) =>
      unit == RecurrenceUnit.weekly && weekdays.contains(from.weekday)
      ? Recurrence(
          unit: unit,
          interval: interval,
          weekdays: {...weekdays.where((weekday) => weekday != from.weekday), to.weekday},
        )
      : anchoredTo(to);

  @override
  bool operator ==(Object other) => other is Recurrence && other.encode() == encode();

  @override
  int get hashCode => encode().hashCode;
}

/// From the month of [from] to the month of [to].
int monthsBetween(Day from, Day to) => (to.year - from.year) * 12 + to.month - from.month;
