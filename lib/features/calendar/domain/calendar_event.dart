import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/recurrence.dart';

class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.startDay,
    required this.endDay,
    required this.startMinutes,
    required this.endMinutes,
    required this.hue,
    required this.reminderOffset,
    this.extraReminders = const [],
    required this.recurrence,
    required this.untilDay,
    required this.skippedDays,
    required this.createdAt,
  });

  final int id;
  final String title;
  final String description;
  final String location;

  /// The first occurrence, for events that repeat.
  final Day startDay;
  final Day endDay;

  /// Minutes after midnight, or null for an all-day event.
  final int? startMinutes;
  final int? endMinutes;
  final Hue hue;
  final int? reminderOffset;

  /// More reminders, if there is a first one.
  final List<int> extraReminders;
  final Recurrence? recurrence;

  /// The last day on which a repeating event may begin.
  final Day? untilDay;

  /// Occurrences that were deleted one by one.
  final Set<Day> skippedDays;
  final DateTime createdAt;

  bool get isAllDay => startMinutes == null;
  bool get repeats => recurrence != null;

  /// Every reminder, in minutes before the beginning.
  List<int> get reminders => [
    if (reminderOffset case final first?) ...[first, ...extraReminders],
  ];

  /// The same event as if it had only begun on its date [day].
  CalendarEvent from(Day day) => CalendarEvent(
    id: id,
    title: title,
    description: description,
    location: location,
    startDay: day,
    endDay: day.addDays(endDay.difference(startDay)),
    startMinutes: startMinutes,
    endMinutes: endMinutes,
    hue: hue,
    reminderOffset: reminderOffset,
    extraReminders: extraReminders,
    recurrence: recurrence,
    untilDay: untilDay,
    skippedDays: {
      for (final skipped in skippedDays)
        if (!skipped.isBefore(day)) skipped,
    },
    createdAt: createdAt,
  );

  bool startsOn(Day day) => switch (recurrence) {
    null => day == startDay,
    final rule =>
      (untilDay == null || !day.isAfter(untilDay!)) &&
          !skippedDays.contains(day) &&
          rule.onOrAfter(startDay, day) == day,
  };

  /// The occurrence that [day] is part of, if any.
  EventDate? on(Day day) {
    for (var back = 0; back <= endDay.difference(startDay); back++) {
      final start = day.addDays(-back);
      if (startsOn(start)) return EventDate(this, start);
    }
    return null;
  }

  /// Every occurrence that begins inside [range], in order.
  Iterable<EventDate> within(DayRange range) sync* {
    final rule = recurrence;
    if (rule == null) {
      if (range.contains(startDay)) yield EventDate(this, startDay);
      return;
    }
    final last = untilDay == null ? range.end : Day.min(range.end, untilDay!);
    var day = rule.onOrAfter(startDay, range.start);
    while (!day.isAfter(last)) {
      if (!skippedDays.contains(day)) yield EventDate(this, day);
      day = rule.onOrAfter(startDay, day.addDays(1));
    }
  }
}

/// An event on the day one of its occurrences begins.
class EventDate {
  const EventDate(this.event, this.startDay);

  final CalendarEvent event;
  final Day startDay;

  Day get endDay => startDay.addDays(event.endDay.difference(event.startDay));

  bool isOver(DateTime now) {
    final today = Day.of(now);
    if (endDay != today) return endDay.isBefore(today);
    if (event.isAllDay) return false;
    return (event.endMinutes ?? event.startMinutes!) <= now.hour * 60 + now.minute;
  }
}

class EventDraft {
  const EventDraft({
    this.id,
    required this.title,
    this.description = '',
    this.location = '',
    required this.startDay,
    required this.endDay,
    this.startMinutes,
    this.endMinutes,
    required this.hue,
    this.reminderOffset,
    this.extraReminders = const [],
    this.recurrence,
    this.untilDay,
  });

  final int? id;
  final String title;
  final String description;
  final String location;
  final Day startDay;
  final Day endDay;
  final int? startMinutes;
  final int? endMinutes;
  final Hue hue;
  final int? reminderOffset;
  final List<int> extraReminders;
  final Recurrence? recurrence;
  final Day? untilDay;
}

abstract interface class EventRepository {
  Stream<List<CalendarEvent>> watchAll();

  /// Saves a new event, or one that did not repeat before.
  Future<int> save(EventDraft draft);

  /// Changes every date of a repeating event. [draft] describes the one that
  /// began on [from]. If it was moved, all others move along.
  Future<void> saveSeries(EventDraft draft, {required Day from});

  /// The same for the date that began on [from] and all later ones, which
  /// become an event of their own. Returns its id.
  Future<int> saveFollowing(EventDraft draft, {required Day from});

  /// Adds events from elsewhere, each with its skipped days, and returns their
  /// ids.
  Future<List<int>> addAll(Iterable<(EventDraft, Set<Day>)> events);

  /// Takes back [addAll] without a trace in the trash.
  Future<void> removeAll(Iterable<int> ids);

  /// Takes the occurrence that begins on [day] out of a repeating event and
  /// saves [draft] in its place, as an event of its own.
  Future<int> replaceDate(int id, Day day, EventDraft draft);

  /// Moves the event to the trash and returns its place there.
  Future<int?> delete(int id);

  /// The same for the occurrence that begins on [day] alone, or with
  /// [following] for this and all later ones.
  Future<int?> deleteDate(int id, Day day, {bool following = false});
}
