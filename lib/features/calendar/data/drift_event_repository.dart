import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../tasks/domain/recurrence.dart';
import '../domain/calendar_event.dart';

class DriftEventRepository implements EventRepository {
  DriftEventRepository(this._db, this._clock) : _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final TrashStore _trash;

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

  /// [rule] is kept as it is.
  CalendarEventsCompanion _fields(EventDraft draft, Recurrence? rule) {
    final title = draft.title.trim();
    if (title.isEmpty) throw ArgumentError.value(draft.title, 'title', 'must not be empty');
    return CalendarEventsCompanion(
      title: Value(title),
      description: Value(draft.description.trim()),
      location: Value(draft.location.trim()),
      startDay: Value(draft.startDay),
      endDay: Value(Day.max(draft.startDay, draft.endDay)),
      startMinutes: Value(draft.startMinutes),
      endMinutes: Value(draft.startMinutes == null ? null : draft.endMinutes),
      hue: Value(draft.hue),
      reminderOffset: Value(draft.reminderOffset),
      recurrence: Value(rule),
      untilDay: Value(switch (draft.untilDay) {
        final until? when rule != null => Day.max(draft.startDay, until),
        _ => null,
      }),
    );
  }

  @override
  Future<int> save(EventDraft draft) async {
    final rule = draft.recurrence?.anchoredTo(draft.startDay);
    final fields = _fields(draft, rule);
    final id = draft.id;
    if (id != null) {
      await _db.transaction(() async {
        await _db.claim('calendar_events', id);
        final existing = await _find(id);
        // Skipped days belong to the old rhythm.
        final moved =
            existing != null &&
            (existing.startDay != draft.startDay || existing.recurrence != rule);
        await (_db.update(_db.calendarEvents)..where((e) => e.id.equals(id))).write(
          moved ? fields.copyWith(skippedDays: const Value({})) : fields,
        );
      });
      return id;
    }
    return _db
        .into(_db.calendarEvents)
        .insert(fields.copyWith(createdAt: Value(_clock().toUtc())));
  }

  @override
  Future<List<int>> addAll(Iterable<(EventDraft, Set<Day>)> events) =>
      _db.transaction(() async {
        final now = _clock().toUtc();
        return [
          for (final (draft, skipped) in events)
            await _db
                .into(_db.calendarEvents)
                .insert(
                  _fields(
                    draft,
                    draft.recurrence,
                  ).copyWith(skippedDays: Value(skipped), createdAt: Value(now)),
                ),
        ];
      });

  @override
  Future<void> removeAll(Iterable<int> ids) =>
      (_db.delete(_db.calendarEvents)..where((e) => e.id.isIn(ids))).go();

  @override
  Future<int> replaceDate(int id, Day day, EventDraft draft) => _db.transaction(() async {
    await skip(id, day);
    return save(draft);
  });

  @override
  Future<void> skip(int id, Day day) => _setSkipped(id, (days) => {...days, day});

  @override
  Future<void> undoSkip(int id, Day day) =>
      _setSkipped(id, (days) => days.where((d) => d != day).toSet());

  Future<void> _setSkipped(int id, Set<Day> Function(Set<Day> days) change) =>
      _db.transaction(() async {
        final event = await _find(id);
        if (event == null) return;
        await (_db.update(_db.calendarEvents)..where((e) => e.id.equals(id))).write(
          CalendarEventsCompanion(skippedDays: Value(change(event.skippedDays))),
        );
      });

  Future<CalendarEvent?> _find(int id) =>
      (_db.select(_db.calendarEvents)..where((e) => e.id.equals(id))).getSingleOrNull();

  @override
  Future<int?> delete(int id) async {
    final event = await _find(id);
    return event == null ? null : _trash.discard(TrashKind.event, id, title: event.title);
  }
}
