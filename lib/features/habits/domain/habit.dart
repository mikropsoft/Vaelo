import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';

enum HabitCadence { daily, weekdays, perWeek, interval }

/// When a habit is expected. Stored as compact text, e.g. `weekdays:1,3,5`.
class HabitSchedule {
  const HabitSchedule.daily() : cadence = HabitCadence.daily, weekdays = const {}, amount = 1;

  const HabitSchedule.onWeekdays(this.weekdays) : cadence = HabitCadence.weekdays, amount = 1;

  const HabitSchedule.timesPerWeek(this.amount)
    : cadence = HabitCadence.perWeek,
      weekdays = const {};

  const HabitSchedule.everyDays(this.amount)
    : cadence = HabitCadence.interval,
      weekdays = const {};

  factory HabitSchedule.decode(String raw) {
    final parts = raw.split(':');
    final cadence = HabitCadence.values.byName(parts.first);
    final schedule = switch (cadence) {
      HabitCadence.daily => const HabitSchedule.daily(),
      HabitCadence.weekdays => HabitSchedule.onWeekdays(
        parts[1].split(',').map(int.parse).toSet(),
      ),
      HabitCadence.perWeek => HabitSchedule.timesPerWeek(int.parse(parts[1])),
      HabitCadence.interval => HabitSchedule.everyDays(int.parse(parts[1])),
    };
    if (schedule.amount < 1 || schedule.weekdays.any((d) => d < 1 || d > 7)) {
      throw FormatException('Invalid schedule', raw);
    }
    return schedule;
  }

  final HabitCadence cadence;
  final Set<int> weekdays;

  /// Times per week, or days between occurrences.
  final int amount;

  bool get isFlexible => cadence == HabitCadence.perWeek;

  String encode() => switch (cadence) {
    HabitCadence.daily => 'daily',
    HabitCadence.weekdays => 'weekdays:${(weekdays.toList()..sort()).join(',')}',
    HabitCadence.perWeek => 'perWeek:$amount',
    HabitCadence.interval => 'interval:$amount',
  };

  @override
  bool operator ==(Object other) => other is HabitSchedule && other.encode() == encode();

  @override
  int get hashCode => encode().hashCode;
}

class Habit {
  const Habit({
    required this.id,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.hue,
    required this.icon,
    required this.schedule,
    required this.targetCount,
    required this.startDay,
    required this.reminderMinutes,
    required this.archivedAt,
    required this.sortOrder,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String description;
  final int? categoryId;
  final Hue hue;
  final String icon;
  final HabitSchedule schedule;

  /// How many times per day it takes to count the day as done.
  final int targetCount;
  final Day startDay;
  final int? reminderMinutes;
  final DateTime? archivedAt;
  final int sortOrder;
  final DateTime createdAt;

  bool get isArchived => archivedAt != null;
}

class HabitLog {
  const HabitLog({
    required this.id,
    required this.habitId,
    required this.day,
    required this.count,
    required this.loggedAt,
  });

  final int id;
  final int habitId;
  final Day day;
  final int count;
  final DateTime loggedAt;
}

class HabitDraft {
  const HabitDraft({
    this.id,
    required this.name,
    this.description = '',
    this.categoryId,
    required this.hue,
    required this.icon,
    this.schedule = const HabitSchedule.daily(),
    this.targetCount = 1,
    required this.startDay,
    this.reminderMinutes,
  });

  final int? id;
  final String name;
  final String description;
  final int? categoryId;
  final Hue hue;
  final String icon;
  final HabitSchedule schedule;
  final int targetCount;
  final Day startDay;
  final int? reminderMinutes;
}

abstract interface class HabitRepository {
  Stream<List<Habit>> watchHabits();
  Stream<List<HabitLog>> watchLogs();

  Future<int> save(HabitDraft draft);

  /// Sets how often the habit was done on [day]; zero removes the record.
  Future<void> setCount(int habitId, Day day, int count);
  Future<void> setArchived(int id, {required bool archived});
  Future<void> reorder(List<int> orderedIds);
  Future<void> delete(int id);
}
