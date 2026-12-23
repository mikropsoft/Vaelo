import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/day.dart';
import '../../../core/utils/clock.dart';
import '../domain/calendar_event.dart';

class DriftEventRepository implements EventRepository {
  const DriftEventRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Stream<List<CalendarEvent>> watchAll() => _db.observe(
    [_db.calendarEvents],
    () =>
        (_db.select(_db.calendarEvents)..orderBy([
              (e) => OrderingTerm(expression: e.startDay),
              (e) => OrderingTerm(expression: e.startMinutes),
            ]))
            .get(),
  );

  @override
  Future<int> save(EventDraft draft) async {
    final title = draft.title.trim();
    if (title.isEmpty) throw ArgumentError.value(draft.title, 'title', 'must not be empty');
    final fields = CalendarEventsCompanion(
      title: Value(title),
      description: Value(draft.description.trim()),
      location: Value(draft.location.trim()),
      startDay: Value(draft.startDay),
      endDay: Value(Day.max(draft.startDay, draft.endDay)),
      startMinutes: Value(draft.startMinutes),
      endMinutes: Value(draft.startMinutes == null ? null : draft.endMinutes),
      hue: Value(draft.hue),
      reminderOffset: Value(draft.reminderOffset),
    );
    final id = draft.id;
    if (id != null) {
      await (_db.update(_db.calendarEvents)..where((e) => e.id.equals(id))).write(fields);
      return id;
    }
    return _db
        .into(_db.calendarEvents)
        .insert(fields.copyWith(createdAt: Value(_clock().toUtc())));
  }

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.calendarEvents)..where((e) => e.id.equals(id))).go();
}
