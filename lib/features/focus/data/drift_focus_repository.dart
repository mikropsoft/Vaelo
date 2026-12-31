import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/row_memory.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../../habits/data/habit_counter.dart';
import '../../habits/domain/habit.dart';
import '../domain/focus.dart';

class DriftFocusRepository implements FocusRepository {
  DriftFocusRepository(this._db, Clock clock)
    : _xp = XpLedger(_db, clock),
      _habits = HabitCounter(_db, clock),
      _trash = TrashStore(_db, clock);

  final AppDatabase _db;
  final XpLedger _xp;
  final HabitCounter _habits;
  final TrashStore _trash;
  late final _sessions = RowMemory(_db, _db.focusSessions, orderBy: 'started_at DESC');

  @override
  Stream<List<FocusSession>> watchSessions() =>
      _db.observe([_db.focusSessions], _sessions.load);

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
      habitId: row.habitId,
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
            habitId: Value((await _habit(active.habitId))?.id),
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

  Future<Habit?> _habit(int? id) async => id == null
      ? null
      : await (_db.select(_db.habits)..where((h) => h.id.equals(id))).getSingleOrNull();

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
            plannedSeconds: active.isOpen ? elapsed : active.plannedSeconds,
            elapsedSeconds: elapsed,
            startedAt: active.startedAt.toUtc(),
            endedAt: (finished ? active.endsAt ?? now : now).toUtc(),
            day: Day.of(active.startedAt),
            completed: finished || active.isOpen,
            habitId: Value(active.habitId),
          ),
        );
    await _countForHabit(session);
    await _xp.award(XpSource.focus, session.id, XpRules.focus(elapsed));
    return session;
  });

  @override
  Future<int> saveSession(FocusSessionDraft draft) => _db.transaction(() async {
    final before = draft.id == null
        ? null
        : await (_db.select(
            _db.focusSessions,
          )..where((s) => s.id.equals(draft.id!))).getSingleOrNull();
    final seconds = draft.minutes * 60;
    final same = before != null && before.elapsedSeconds ~/ 60 == draft.minutes;
    final row = FocusSessionsCompanion(
      taskId: Value(await _existing(draft.aim.taskId)),
      habitId: Value((await _habit(draft.aim.habitId))?.id),
      plannedSeconds: Value(before == null || !same ? seconds : before.plannedSeconds),
      elapsedSeconds: Value(same ? before.elapsedSeconds : seconds),
      startedAt: Value(draft.startedAt.toUtc()),
      // The pauses in between are kept.
      endedAt: Value(
        draft.startedAt
            .add(
              same ? before.endedAt.difference(before.startedAt) : Duration(seconds: seconds),
            )
            .toUtc(),
      ),
      day: Value(Day.of(draft.startedAt)),
      completed: Value(before == null || !same || before.completed),
    );
    if (before == null) {
      final session = await _db.into(_db.focusSessions).insertReturning(row);
      await _countForHabit(session);
      await _xp.award(XpSource.focus, session.id, XpRules.focus(seconds));
      return session.id;
    }
    final session = (await (_db.update(
      _db.focusSessions,
    )..where((s) => s.id.equals(before.id))).writeReturning(row)).single;
    if (session.aim != before.aim || session.day != before.day || !same) {
      await _countForHabit(before, sign: -1);
      await _countForHabit(session);
    }
    if (!same) {
      await _xp.revoke(XpSource.focus, session.id);
      await _xp.award(XpSource.focus, session.id, XpRules.focus(seconds));
    }
    return session.id;
  });

  /// A session is one more time for its habit, or with a habit that counts
  /// minutes, as many as it took. Ended early, it only counts by the minute.
  Future<void> _countForHabit(FocusSession session, {int sign = 1}) async {
    final habit = await _habit(session.habitId);
    if (habit == null) return;
    final amount = habit.focusMinutes
        ? session.elapsedSeconds ~/ 60
        : session.completed
        ? 1
        : 0;
    if (amount > 0) await _habits.add(habit.id, session.day, sign * amount);
  }

  @override
  Future<int?> deleteSession(int id) async {
    final session = await (_db.select(
      _db.focusSessions,
    )..where((s) => s.id.equals(id))).getSingleOrNull();
    return session == null
        ? null
        : _trash.discard(
            TrashKind.focus,
            id,
            title: session.day.iso,
            xpKey: XpSource.focus.keyOf(id),
          );
  }
}
