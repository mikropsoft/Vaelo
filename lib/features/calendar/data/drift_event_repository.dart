import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../domain/calendar_event.dart';
import '../domain/series_shift.dart';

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
      extraReminders: Value(draft.reminderOffset == null ? const [] : draft.extraReminders),
      recurrence: Value(rule),
      untilDay: Value(switch (draft.untilDay) {
        final until? when rule != null => Day.max(draft.startDay, until),
        _ => null,
      }),
    );
  }

  @override
  Future<int> save(EventDraft draft) async {
    final fields = _fields(draft, draft.recurrence?.anchoredTo(draft.startDay));
    final id = draft.id;
    if (id == null) return _insert(fields);
    await _db.transaction(() async {
      await _db.claim('calendar_events', id);
      await _write(id, fields.copyWith(skippedDays: const Value({})));
    });
    return id;
  }

  Future<int> _insert(CalendarEventsCompanion fields) =>
      _db.into(_db.calendarEvents).insert(fields.copyWith(createdAt: Value(_clock().toUtc())));

  Future<void> _write(int id, CalendarEventsCompanion fields) =>
      (_db.update(_db.calendarEvents)..where((e) => e.id.equals(id))).write(fields);

  @override
  Future<void> saveSeries(EventDraft draft, {required Day from}) => _db.transaction(() async {
    final id = draft.id!;
    final event = await _find(id);
    if (event == null || !event.repeats) {
      await save(draft);
      return;
    }
    await _db.claim('calendar_events', id);
    final (fields, place) = _shifted(event, draft, from);
    await _write(id, fields);
    await _trash.moveDates(id, place);
  });

  @override
  Future<int> saveFollowing(EventDraft draft, {required Day from}) => _db.transaction(() async {
    final event = await _find(draft.id!);
    if (event == null || !event.repeats || !from.isAfter(event.startDay)) {
      await saveSeries(draft, from: from);
      return draft.id!;
    }
    await _db.claim('calendar_events', event.id);
    final (fields, _) = _shifted(event.from(from), draft, from);
    await _endBefore(event.id, from);
    return _insert(fields);
  });

  /// What [event] looks like after its date [from] was changed to [draft], and
  /// where its other dates are now.
  (CalendarEventsCompanion, Day Function(Day day)) _shifted(
    CalendarEvent event,
    EventDraft draft,
    Day from,
  ) {
    final rule = draft.recurrence;
    EventDraft at(Day start, Day? until) => EventDraft(
      title: draft.title,
      description: draft.description,
      location: draft.location,
      startDay: start,
      endDay: start.addDays(draft.endDay.difference(draft.startDay)),
      startMinutes: draft.startMinutes,
      endMinutes: draft.endMinutes,
      hue: draft.hue,
      reminderOffset: draft.reminderOffset,
      extraReminders: draft.extraReminders,
      untilDay: until,
    );
    if (rule == event.recurrence) {
      final shift = SeriesShift(event, from: from, to: draft.startDay);
      return (
        _fields(
          at(shift.start, draft.untilDay == event.untilDay ? shift.until : draft.untilDay),
          shift.rule,
        ).copyWith(skippedDays: Value(shift.skipped(event.skippedDays))),
        shift.place,
      );
    }
    if (rule == null) {
      // The date that was open is the one that stays.
      return (
        _fields(at(draft.startDay, null), null).copyWith(skippedDays: const Value({})),
        (day) => day,
      );
    }
    // A new rhythm. Dates that were deleted stay so if there is still one.
    final start = event.startDay.addDays(draft.startDay.difference(from));
    final anchored = rule.anchoredTo(start);
    return (
      _fields(at(start, draft.untilDay), anchored).copyWith(
        skippedDays: Value({
          for (final day in event.skippedDays)
            if (anchored.onOrAfter(start, day) == day) day,
        }),
      ),
      (day) => day,
    );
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
    if (await _find(id) case final event?) await _skip(event, day);
    return save(draft);
  });

  Future<void> _skip(CalendarEvent event, Day day) => _write(
    event.id,
    CalendarEventsCompanion(skippedDays: Value({...event.skippedDays, day})),
  );

  Future<void> _endBefore(int id, Day day) =>
      _write(id, CalendarEventsCompanion(untilDay: Value(day.addDays(-1))));

  @override
  Future<int?> deleteDate(int id, Day day, {bool following = false}) =>
      _db.transaction(() async {
        final event = await _find(id);
        if (event == null) return null;
        if (following && !day.isAfter(event.startDay)) return delete(id);
        following ? await _endBefore(id, day) : await _skip(event, day);
        return _trash.discardDate(
          EventCut(event: id, day: day, following: following, until: event.untilDay),
          title: event.title,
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
