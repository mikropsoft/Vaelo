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
    this.unit = '',
    this.focusMinutes = false,
    required this.goalId,
    required this.startDay,
    required this.reminderMinutes,
    this.extraReminders = const [],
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

  /// What is counted, in the user's own words, or empty.
  final String unit;

  /// Whether focused time counts in minutes. Otherwise a session counts once.
  final bool focusMinutes;
  final int? goalId;
  final Day startDay;
  final int? reminderMinutes;

  /// More times of the day, if there is a first one.
  final List<int> extraReminders;
  final DateTime? archivedAt;
  final int sortOrder;
  final DateTime createdAt;

  bool get isArchived => archivedAt != null;

  /// Every time of the day it is brought to mind, in minutes.
  List<int> get reminders => [
    if (reminderMinutes case final first?) ...[first, ...extraReminders],
  ];
}

class HabitLog {
  const HabitLog({
    required this.id,
    required this.habitId,
    required this.day,
    required this.count,
  });

  final int id;
  final int habitId;
  final Day day;
  final int count;
}

/// The schedule and target a habit had before [untilDay].
class HabitChange {
  const HabitChange({
    required this.id,
    required this.habitId,
    required this.untilDay,
    required this.schedule,
    required this.targetCount,
  });

  final int id;
  final int habitId;
  final Day untilDay;
  final HabitSchedule schedule;
  final int targetCount;
}

/// Days on which a habit is not expected and nothing is missed.
class HabitPause {
  const HabitPause({
    required this.id,
    required this.habitId,
    required this.fromDay,
    required this.untilDay,
  });

  final int id;
  final int habitId;
  final Day fromDay;

  /// The last day of the pause, or null while it is open.
  final Day? untilDay;

  bool contains(Day day) =>
      !day.isBefore(fromDay) && (untilDay == null || !day.isAfter(untilDay!));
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
    this.unit = '',
    this.focusMinutes = false,
    this.goalId,
    required this.startDay,
    this.reminderMinutes,
    this.extraReminders = const [],
  });

  final int? id;
  final String name;
  final String description;
  final int? categoryId;
  final Hue hue;
  final String icon;
  final HabitSchedule schedule;
  final int targetCount;
  final String unit;
  final bool focusMinutes;
  final int? goalId;
  final Day startDay;
  final int? reminderMinutes;
  final List<int> extraReminders;
}

abstract interface class HabitRepository {
  Stream<List<Habit>> watchHabits();
  Stream<List<HabitLog>> watchLogs();
  Stream<List<HabitChange>> watchChanges();
  Stream<List<HabitPause>> watchPauses();

  /// A new schedule or target counts from today; earlier days keep the old one.
  Future<int> save(HabitDraft draft);

  /// Sets how often the habit was done on [day]; zero removes the record.
  Future<void> setCount(int habitId, Day day, int count);

  /// Adds [amount] to what is there at that moment, so that quick taps in a row
  /// all count. Returns the new count.
  Future<int> addCount(int habitId, Day day, int amount);
  Future<void> setArchived(int id, {required bool archived});

  /// Pauses from today up to and including [until], or until it is resumed.
  Future<void> pause(int id, {Day? until});
  Future<void> resume(int id);
  Future<void> reorder(List<int> orderedIds);

  /// Moves the habit to the trash and returns its place there.
  Future<int?> delete(int id);
}
