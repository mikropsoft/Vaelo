import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';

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
    required this.createdAt,
  });

  final int id;
  final String title;
  final String description;
  final String location;
  final Day startDay;
  final Day endDay;

  /// Minutes after midnight, or null for an all-day event.
  final int? startMinutes;
  final int? endMinutes;
  final Hue hue;
  final int? reminderOffset;
  final DateTime createdAt;

  bool get isAllDay => startMinutes == null;
  bool occursOn(Day day) => DayRange(startDay, endDay).contains(day);

  bool isOver(DateTime now) {
    final today = Day.of(now);
    if (endDay != today) return endDay.isBefore(today);
    if (isAllDay) return false;
    return (endMinutes ?? startMinutes!) <= now.hour * 60 + now.minute;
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
}

abstract interface class EventRepository {
  Stream<List<CalendarEvent>> watchAll();
  Future<int> save(EventDraft draft);
  Future<void> delete(int id);
}
