import '../../../core/domain/day.dart';

enum RecurrenceUnit { daily, weekly, monthly, yearly }

/// How a task repeats. Stored as compact text, e.g. `weekly:2:1,4`.
class Recurrence {
  const Recurrence({
    required this.unit,
    this.interval = 1,
    this.weekdays = const {},
    this.anchorDay,
  }) : assert(interval > 0);

  factory Recurrence.decode(String raw) {
    final parts = raw.split(':');
    final unit = RecurrenceUnit.values.byName(parts[0]);
    final interval = int.parse(parts[1]);
    if (interval < 1) throw FormatException('Invalid recurrence', raw);
    final extra = parts.length > 2 ? parts[2] : '';
    final weekdays = unit == RecurrenceUnit.weekly && extra.isNotEmpty
        ? extra.split(',').map(int.parse).toSet()
        : const <int>{};
    if (weekdays.any((d) => d < 1 || d > 7)) throw FormatException('Invalid recurrence', raw);
    return switch (unit) {
      RecurrenceUnit.weekly => Recurrence(unit: unit, interval: interval, weekdays: weekdays),
      RecurrenceUnit.monthly || RecurrenceUnit.yearly => Recurrence(
        unit: unit,
        interval: interval,
        anchorDay: int.tryParse(extra),
      ),
      RecurrenceUnit.daily => Recurrence(unit: unit, interval: interval),
    };
  }

  final RecurrenceUnit unit;
  final int interval;
  final Set<int> weekdays;

  /// Day of month the rule was created on, so "the 31st" survives February.
  final int? anchorDay;

  String encode() {
    final extra = switch (unit) {
      RecurrenceUnit.weekly => (weekdays.toList()..sort()).join(','),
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
      case RecurrenceUnit.monthly:
        return from.addMonths(interval, anchor: anchorDay);
      case RecurrenceUnit.yearly:
        return from.addMonths(12 * interval, anchor: anchorDay);
    }
  }

  /// The occurrence to create once the one due on [due] is completed on
  /// [today]. Occurrences missed in the meantime are skipped.
  Day nextAfterCompletion({required Day due, required Day today}) {
    var candidate = next(due);
    while (candidate.isBefore(today)) {
      candidate = next(candidate);
    }
    return candidate;
  }

  Recurrence anchoredTo(Day day) => switch (unit) {
    RecurrenceUnit.monthly ||
    RecurrenceUnit.yearly => Recurrence(unit: unit, interval: interval, anchorDay: day.day),
    _ => this,
  };

  @override
  bool operator ==(Object other) => other is Recurrence && other.encode() == encode();

  @override
  int get hashCode => encode().hashCode;
}
