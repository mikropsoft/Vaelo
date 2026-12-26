import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/focus.dart';

class DriftFocusRepository implements FocusRepository {
  DriftFocusRepository(this._db, Clock clock)
    : _xp = XpLedger(_db, clock),
      _trash = TrashStore(_db, clock);

  final AppDatabase _db;
  final XpLedger _xp;
  final TrashStore _trash;

  @override
  Stream<List<FocusSession>> watchSessions() => _db.observe(
    [_db.focusSessions],
    () =>
        (_db.select(_db.focusSessions)..orderBy([(s) => OrderingTerm.desc(s.startedAt)])).get(),
  );

  @override
  Stream<ActiveFocus?> watchActive() => _db.observe([_db.activeFocusRows], loadActive);

  @override
  Future<ActiveFocus?> loadActive() async {
    final row = await _db.select(_db.activeFocusRows).getSingleOrNull();
    if (row == null) return null;
    return ActiveFocus(
      phase: row.phase,
      round: row.round,
      plannedSeconds: row.plannedSeconds,
      startedAt: row.startedAt,
      accumulatedMs: row.accumulatedMs,
      resumedAt: row.resumedAt,
      taskId: row.taskId,
    );
  }

  @override
  Future<void> saveActive(ActiveFocus? active) async {
    if (active == null) {
      await _db.delete(_db.activeFocusRows).go();
      return;
    }
    await _db
        .into(_db.activeFocusRows)
        .insertOnConflictUpdate(
          ActiveFocusRowsCompanion.insert(
            id: const Value(1),
            phase: active.phase,
            round: active.round,
            plannedSeconds: active.plannedSeconds,
            startedAt: active.startedAt.toUtc(),
            accumulatedMs: active.accumulatedMs,
            resumedAt: Value(active.resumedAt?.toUtc()),
            taskId: Value(await _existing(active.taskId)),
          ),
        );
  }

  /// A notification may offer to go on with a task that is gone by now.
  Future<int?> _existing(int? taskId) async {
    if (taskId == null) return null;
    final task = await (_db.select(
      _db.tasks,
    )..where((t) => t.id.equals(taskId))).getSingleOrNull();
    return task?.id;
  }

  @override
  Future<FocusSession?> finishActive(DateTime now) => _db.transaction(() async {
    final active = await loadActive();
    if (active == null) return null;
    await _db.delete(_db.activeFocusRows).go();
    if (active.phase != FocusPhase.focus) return null;

    final finished = active.isFinished(now);
    final elapsed = active.elapsed(now).inSeconds;
    if (!finished && elapsed < FocusRepository.minimumSeconds) return null;

    final session = await _db
        .into(_db.focusSessions)
        .insertReturning(
          FocusSessionsCompanion.insert(
            taskId: Value(active.taskId),
            plannedSeconds: active.plannedSeconds,
            elapsedSeconds: elapsed,
            startedAt: active.startedAt.toUtc(),
            endedAt: (finished ? active.endsAt ?? now : now).toUtc(),
            day: Day.of(active.startedAt),
            completed: finished,
          ),
        );
    await _xp.award('focus:${session.id}', XpSource.focus, XpRules.focus(elapsed));
    return session;
  });

  @override
  Future<int?> deleteSession(int id) async {
    final session = await (_db.select(
      _db.focusSessions,
    )..where((s) => s.id.equals(id))).getSingleOrNull();
    return session == null
        ? null
        : _trash.discard(TrashKind.focus, id, title: session.day.iso, xpKey: 'focus:$id');
  }
}
