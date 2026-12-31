import 'dart:math';

import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/row_memory.dart';
import '../../../core/database/tag_store.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/domain/reminders.dart';
import '../../../core/domain/tag.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/task.dart';

class DriftTaskRepository implements TaskRepository {
  DriftTaskRepository(this._db, this._clock)
    : _xp = XpLedger(_db, _clock),
      _tags = TagStore(_db),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;
  final TagStore _tags;
  final TrashStore _trash;
  late final _tasks = RowMemory(_db, _db.tasks, orderBy: 'sort_order');
  late final _subtasks = RowMemory(_db, _db.subtasks, orderBy: 'sort_order');

  @override
  Stream<List<TaskItem>> watchAll() => _db.observe(
    [_db.tasks, _db.subtasks, _db.tags, _db.taskTags],
    () => _db.transaction(() async {
      final tasks = await _tasks.load();
      final subtasks = await _subtasks.load();
      final links = await _db.select(_db.taskTags).join([
        innerJoin(_db.tags, _db.tags.id.equalsExp(_db.taskTags.tagId)),
      ]).get();

      final subtasksByTask = subtasks.groupListsBy((s) => s.taskId);
      final tagsByTask = <int, List<Tag>>{};
      for (final row in links) {
        tagsByTask
            .putIfAbsent(row.readTable(_db.taskTags).taskId, () => [])
            .add(row.readTable(_db.tags));
      }
      return [
        for (final task in tasks)
          TaskItem(
            task: task,
            subtasks: subtasksByTask[task.id] ?? const [],
            tags: tagsByTask[task.id] ?? const [],
          ),
      ];
    }),
  );

  @override
  Stream<List<Tag>> watchTags() => _db.observe([
    _db.tags,
  ], () => (_db.select(_db.tags)..orderBy([(t) => OrderingTerm(expression: t.name)])).get());

  @override
  Stream<List<Postponement>> watchPostponements() =>
      _db.observe([_db.postponements], _db.select(_db.postponements).get);

  @override
  Future<int> save(TaskDraft draft) => _db.transaction(() async {
    final now = _clock();
    final title = draft.title.trim();
    if (title.isEmpty) throw ArgumentError.value(draft.title, 'title', 'must not be empty');

    final existing = draft.id == null ? null : await _find(draft.id!);
    final dueDay = draft.dueDay ?? (draft.recurrence == null ? null : Day.of(now));
    final reminders = dueDay == null
        ? const <int>[]
        : {?draft.reminderOffset, ...draft.extraReminders}.take(mostReminders).toList();
    final fields = TasksCompanion(
      title: Value(title),
      description: Value(draft.description.trim()),
      priority: Value(draft.priority),
      categoryId: Value(draft.categoryId),
      goalId: Value(draft.goalId),
      dueDay: Value(dueDay),
      dueMinutes: Value(dueDay == null ? null : draft.dueMinutes),
      reminderOffset: Value(reminders.firstOrNull),
      extraReminders: Value(reminders.skip(1).toList()),
      recurrence: Value(_anchor(draft.recurrence, dueDay, existing)),
      untilDay: Value(switch (draft.untilDay) {
        final until? when draft.recurrence != null => Day.max(until, dueDay!),
        _ => null,
      }),
      timesLeft: Value(switch (draft.timesLeft) {
        final times? when draft.recurrence != null && draft.untilDay == null => max(1, times),
        _ => null,
      }),
      seriesDay: Value(
        _keepsSeries(draft.recurrence, dueDay, existing) ? existing!.seriesDay : null,
      ),
      plannedMinutes: Value(draft.plannedMinutes),
      updatedAt: Value(now.toUtc()),
    );

    final int id;
    if (existing == null) {
      id = await _db
          .into(_db.tasks)
          .insert(
            fields.copyWith(sortOrder: Value(await _topOrder()), createdAt: Value(now.toUtc())),
          );
    } else {
      id = existing.id;
      await _db.claim('tasks', id);
      await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(fields);
      await _notePostponement(existing, dueDay, now);
    }

    await _saveSubtasks(id, draft.subtasks);
    await _tags.setTaskTags(id, draft.tags);
    return id;
  });

  @override
  Future<List<int>> addAll(List<TaskDraft> drafts) => _db.transaction(
    // Each one goes on top of the others.
    () async => [for (final draft in drafts.reversed) await save(draft)],
  );

  @override
  Future<void> removeAll(Iterable<int> ids) =>
      (_db.delete(_db.tasks)..where((t) => t.id.isIn(ids))).go();

  @override
  Future<void> setDone(int id, {required bool done}) => _db.transaction(() async {
    final task = await _find(id);
    if (task == null || task.isDone == done) return;
    final now = _clock();
    await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        completedAt: Value(done ? now.toUtc() : null),
        completedDay: Value(done ? Day.of(now) : null),
        updatedAt: Value(now.toUtc()),
      ),
    );

    if (done) {
      final subtasks = await _subtasksOf(id);
      await _xp.award(
        XpSource.task,
        id,
        XpRules.task(
          priority: task.priority.index,
          subtasks: subtasks.where((s) => s.done).length,
        ),
      );
      await _spawnNext(task, subtasks, now);
    } else {
      await _xp.revoke(XpSource.task, id);
      await _removeUntouchedSpawn(id);
    }
  });

  @override
  Future<void> setAllDone(Iterable<int> ids, {required bool done}) => _db.transaction(() async {
    for (final id in ids) {
      await setDone(id, done: done);
    }
  });

  @override
  Future<void> setSubtaskDone(int subtaskId, {required bool done}) => (_db.update(
    _db.subtasks,
  )..where((s) => s.id.equals(subtaskId))).write(SubtasksCompanion(done: Value(done)));

  @override
  Future<void> addSubtask(int taskId, String title) => _db.transaction(() async {
    if (title.trim().isEmpty || await _find(taskId) == null) return;
    final steps = await _subtasksOf(taskId);
    await _db
        .into(_db.subtasks)
        .insert(
          SubtasksCompanion.insert(
            taskId: taskId,
            title: title.trim(),
            done: false,
            sortOrder: steps.isEmpty ? 0 : steps.last.sortOrder + 1,
          ),
        );
  });

  @override
  Future<List<TaskMove>> reschedule(Iterable<int> ids, Day day) => _db.transaction(() async {
    final now = _clock();
    final moves = <TaskMove>[];
    for (final id in ids) {
      final task = await _find(id);
      if (task == null || task.dueDay == day) continue;
      final series = task.recurrence == null ? null : task.seriesDay ?? task.dueDay;
      await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
        TasksCompanion(
          dueDay: Value(day),
          seriesDay: Value(series == day ? null : series),
          updatedAt: Value(now.toUtc()),
        ),
      );
      moves.add(
        TaskMove(
          taskId: id,
          dueDay: task.dueDay,
          seriesDay: task.seriesDay,
          timesLeft: task.timesLeft,
          postponementId: await _notePostponement(task, day, now),
        ),
      );
    }
    return moves;
  });

  @override
  Future<TaskMove?> skip(int id) => _db.transaction(() async {
    final task = await _find(id);
    final due = task?.dueDay;
    if (task == null || due == null || task.isDone) return null;
    final now = _clock();
    final next = task.nextDue(Day.max(due, Day.of(now)));
    if (next == null) return null;
    final steps = await _subtasksOf(id);
    final move = TaskMove(
      taskId: id,
      dueDay: due,
      seriesDay: task.seriesDay,
      timesLeft: task.timesLeft,
      doneSteps: [
        for (final step in steps)
          if (step.done) step.id,
      ],
    );
    await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        dueDay: Value(next),
        seriesDay: const Value(null),
        timesLeft: Value(_oneLess(task.timesLeft)),
        updatedAt: Value(now.toUtc()),
      ),
    );
    await (_db.update(
      _db.subtasks,
    )..where((s) => s.taskId.equals(id))).write(const SubtasksCompanion(done: Value(false)));
    return move;
  });

  @override
  Future<void> undoReschedule(List<TaskMove> moves) => _db.transaction(() async {
    for (final move in moves) {
      await (_db.update(_db.tasks)..where((t) => t.id.equals(move.taskId))).write(
        TasksCompanion(
          dueDay: Value(move.dueDay),
          seriesDay: Value(move.seriesDay),
          timesLeft: Value(move.timesLeft),
          updatedAt: Value(_clock().toUtc()),
        ),
      );
      await (_db.update(_db.subtasks)..where((s) => s.id.isIn(move.doneSteps))).write(
        const SubtasksCompanion(done: Value(true)),
      );
      final noted = move.postponementId;
      if (noted == null) continue;
      await (_db.delete(_db.postponements)..where((p) => p.id.equals(noted))).go();
    }
  });

  @override
  Future<void> reorder(List<int> orderedIds) => _db.transaction(() async {
    final rows = await (_db.select(_db.tasks)..where((t) => t.id.isIn(orderedIds))).get();
    final slots = rows.map((t) => t.sortOrder).sorted((a, b) => a.compareTo(b));
    // Equal places would leave the order between two tasks open.
    for (var i = 1; i < slots.length; i++) {
      if (slots[i] <= slots[i - 1]) slots[i] = slots[i - 1] + 1e-6;
    }
    final current = {for (final row in rows) row.id: row.sortOrder};
    final ids = orderedIds.where(current.containsKey).toList();
    for (final (index, id) in ids.indexed) {
      if (current[id] == slots[index]) continue;
      await (_db.update(
        _db.tasks,
      )..where((t) => t.id.equals(id))).write(TasksCompanion(sortOrder: Value(slots[index])));
    }
  });

  @override
  Future<List<TaskTraits>> style(
    Iterable<int> ids, {
    TaskPriority? priority,
    int? Function()? categoryId,
    List<String> addTags = const [],
  }) => _db.transaction(() async {
    final before = <TaskTraits>[];
    for (final id in ids) {
      final task = await _find(id);
      if (task == null) continue;
      final traits = TaskTraits(
        taskId: id,
        priority: task.priority,
        categoryId: task.categoryId,
        tags: await _tags.taskTags(id),
      );
      before.add(traits);
      await _applyTraits(
        TaskTraits(
          taskId: id,
          priority: priority ?? task.priority,
          categoryId: categoryId == null ? task.categoryId : categoryId(),
          tags: [...traits.tags, ...addTags],
        ),
      );
    }
    return before;
  });

  @override
  Future<void> undoStyle(List<TaskTraits> traits) => _db.transaction(() async {
    for (final one in traits) {
      await _applyTraits(one);
    }
  });

  Future<void> _applyTraits(TaskTraits traits) async {
    final id = traits.taskId;
    await _db.claim('tasks', id);
    final found = await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        priority: Value(traits.priority),
        categoryId: Value(traits.categoryId),
        updatedAt: Value(_clock().toUtc()),
      ),
    );
    if (found > 0) await _tags.setTaskTags(id, traits.tags);
  }

  @override
  Future<int?> delete(int id) async {
    final task = await _find(id);
    return task == null ? null : _trash.discard(TrashKind.task, id, title: task.title);
  }

  @override
  Future<List<int>> deleteAll(Iterable<int> ids) =>
      _db.transaction(() async => [for (final id in ids) ?await delete(id)]);

  Future<Task?> _find(int id) =>
      (_db.select(_db.tasks)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Subtask>> _subtasksOf(int taskId) =>
      (_db.select(_db.subtasks)
            ..where((s) => s.taskId.equals(taskId))
            ..orderBy([(s) => OrderingTerm(expression: s.sortOrder)]))
          .get();

  Future<double> _topOrder() async {
    final first = _db.tasks.sortOrder.min();
    final row = await (_db.selectOnly(_db.tasks)..addColumns([first])).getSingle();
    return (row.read(first) ?? 1) - 1;
  }

  /// Keeps "the 31st" when an occurrence was clamped to a shorter month and the
  /// user did not pick a new date.
  Recurrence? _anchor(Recurrence? recurrence, Day? dueDay, Task? existing) {
    if (recurrence == null || dueDay == null) return null;
    if (_keepsSeries(recurrence, dueDay, existing)) {
      return Recurrence(
        unit: recurrence.unit,
        interval: recurrence.interval,
        weekdays: recurrence.weekdays,
        anchorDay: existing!.recurrence!.anchorDay,
        monthWeekday: recurrence.monthWeekday,
        afterDone: recurrence.afterDone,
      );
    }
    return recurrence.anchoredTo(dueDay);
  }

  static bool _keepsSeries(Recurrence? recurrence, Day? dueDay, Task? existing) {
    final before = existing?.recurrence;
    return recurrence != null &&
        dueDay != null &&
        before != null &&
        before.unit == recurrence.unit &&
        before.afterDone == recurrence.afterDone &&
        (before.monthWeekday == null) == (recurrence.monthWeekday == null) &&
        existing!.dueDay == dueDay;
  }

  static int? _oneLess(int? times) => times == null ? null : times - 1;

  Future<int?> _notePostponement(Task before, Day? newDay, DateTime now) async {
    final old = before.dueDay;
    if (before.isDone || old == null || newDay == null || !newDay.isAfter(old)) return null;
    return _db
        .into(_db.postponements)
        .insert(
          PostponementsCompanion.insert(
            taskId: before.id,
            fromDay: old,
            toDay: newDay,
            day: Day.of(now),
          ),
        );
  }

  Future<void> _saveSubtasks(int taskId, List<SubtaskDraft> drafts) async {
    final kept = drafts.where((d) => d.title.trim().isNotEmpty).toList();
    final keptIds = kept.map((d) => d.id).nonNulls.toList();
    await (_db.delete(
      _db.subtasks,
    )..where((s) => s.taskId.equals(taskId) & s.id.isNotIn(keptIds))).go();
    for (final (index, draft) in kept.indexed) {
      final fields = SubtasksCompanion(
        taskId: Value(taskId),
        title: Value(draft.title.trim()),
        done: Value(draft.done),
        sortOrder: Value(index),
      );
      if (draft.id == null) {
        await _db.into(_db.subtasks).insert(fields);
      } else {
        await (_db.update(
          _db.subtasks,
        )..where((s) => s.id.equals(draft.id!) & s.taskId.equals(taskId))).write(fields);
      }
    }
  }

  Future<void> _spawnNext(Task task, List<Subtask> subtasks, DateTime now) async {
    final next = task.nextDue(Day.of(now));
    if (next == null) return;
    final alreadySpawned = await (_db.select(
      _db.tasks,
    )..where((t) => t.spawnedFromId.equals(task.id))).get();
    if (alreadySpawned.isNotEmpty) return;

    final nextId = await _db
        .into(_db.tasks)
        .insert(
          TasksCompanion.insert(
            title: task.title,
            description: task.description,
            priority: task.priority,
            categoryId: Value(task.categoryId),
            goalId: Value(task.goalId),
            dueDay: Value(next),
            dueMinutes: Value(task.dueMinutes),
            reminderOffset: Value(task.reminderOffset),
            extraReminders: Value(task.extraReminders),
            recurrence: Value(task.recurrence),
            untilDay: Value(task.untilDay),
            timesLeft: Value(_oneLess(task.timesLeft)),
            plannedMinutes: Value(task.plannedMinutes),
            spawnedFromId: Value(task.id),
            sortOrder: task.sortOrder,
            createdAt: now.toUtc(),
            updatedAt: now.toUtc(),
          ),
        );
    for (final subtask in subtasks) {
      await _db
          .into(_db.subtasks)
          .insert(
            SubtasksCompanion.insert(
              taskId: nextId,
              title: subtask.title,
              done: false,
              sortOrder: subtask.sortOrder,
            ),
          );
    }
    final links = await (_db.select(
      _db.taskTags,
    )..where((t) => t.taskId.equals(task.id))).get();
    for (final link in links) {
      await _db
          .into(_db.taskTags)
          .insert(TaskTagsCompanion.insert(taskId: nextId, tagId: link.tagId));
    }
  }

  Future<void> _removeUntouchedSpawn(int id) async {
    final spawned = await (_db.select(
      _db.tasks,
    )..where((t) => t.spawnedFromId.equals(id))).get();
    for (final task in spawned) {
      if (task.isDone || task.updatedAt != task.createdAt || await _isStarted(task.id)) {
        continue;
      }
      await (_db.delete(_db.tasks)..where((t) => t.id.equals(task.id))).go();
    }
  }

  /// Whether some of it has been done already, in steps or in focused time.
  Future<bool> _isStarted(int id) async {
    final steps = await _subtasksOf(id);
    if (steps.any((step) => step.done)) return true;
    final sessions = await (_db.select(
      _db.focusSessions,
    )..where((s) => s.taskId.equals(id))).get();
    final active = await _db.select(_db.activeFocusRows).get();
    return sessions.isNotEmpty || active.any((row) => row.taskId == id);
  }
}
