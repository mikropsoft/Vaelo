import 'package:drift/drift.dart';

import '../domain/tag.dart';
import 'app_database.dart';

/// Shared tag handling for tasks and notes.
class TagStore implements TagRepository {
  const TagStore(this._db);

  final AppDatabase _db;

  Future<void> setTaskTags(int taskId, List<String> names) async {
    await (_db.delete(_db.taskTags)..where((t) => t.taskId.equals(taskId))).go();
    for (final tagId in await _resolve(names)) {
      await _db
          .into(_db.taskTags)
          .insert(TaskTagsCompanion.insert(taskId: taskId, tagId: tagId));
    }
    await prune();
  }

  /// The names of the tags of a task.
  Future<List<String>> taskTags(int taskId) async {
    final rows = await (_db.select(_db.taskTags).join([
      innerJoin(_db.tags, _db.tags.id.equalsExp(_db.taskTags.tagId)),
    ])..where(_db.taskTags.taskId.equals(taskId))).get();
    return [for (final row in rows) row.readTable(_db.tags).name];
  }

  Future<List<String>> noteTags(int noteId) async {
    final rows = await (_db.select(_db.noteTags).join([
      innerJoin(_db.tags, _db.tags.id.equalsExp(_db.noteTags.tagId)),
    ])..where(_db.noteTags.noteId.equals(noteId))).get();
    return [for (final row in rows) row.readTable(_db.tags).name];
  }

  Future<void> setNoteTags(int noteId, List<String> names) async {
    await (_db.delete(_db.noteTags)..where((t) => t.noteId.equals(noteId))).go();
    for (final tagId in await _resolve(names)) {
      await _db
          .into(_db.noteTags)
          .insert(NoteTagsCompanion.insert(noteId: noteId, tagId: tagId));
    }
    await prune();
  }

  /// Removes tags nothing uses any more.
  Future<void> prune() async {
    final usedByTasks = _db.selectOnly(_db.taskTags)..addColumns([_db.taskTags.tagId]);
    final usedByNotes = _db.selectOnly(_db.noteTags)..addColumns([_db.noteTags.tagId]);
    await (_db.delete(
      _db.tags,
    )..where((t) => t.id.isNotInQuery(usedByTasks) & t.id.isNotInQuery(usedByNotes))).go();
  }

  @override
  Stream<List<TagUse>> watchUses() =>
      _db.observe([_db.tags, _db.taskTags, _db.noteTags], () async {
        final rows = await _db
            .customSelect(
              'SELECT id, name, '
              '(SELECT COUNT(*) FROM task_tags WHERE tag_id = tags.id) AS tasks, '
              '(SELECT COUNT(*) FROM note_tags WHERE tag_id = tags.id) AS notes '
              'FROM tags ORDER BY name',
            )
            .get();
        return [
          for (final row in rows)
            (
              tag: Tag(id: row.read('id'), name: row.read('name')),
              tasks: row.read<int>('tasks'),
              notes: row.read<int>('notes'),
            ),
        ];
      });

  @override
  Future<void> rename(int id, String name) => (_db.update(
    _db.tags,
  )..where((t) => t.id.equals(id))).write(TagsCompanion(name: Value(name.trim())));

  @override
  Future<void> merge(int id, {required int into}) => _db.transaction(() async {
    if (id == into) return;
    for (final (table, column) in [('task_tags', 'task_id'), ('note_tags', 'note_id')]) {
      await _db.customStatement(
        'INSERT OR IGNORE INTO $table ($column, tag_id) '
        'SELECT $column, ? FROM $table WHERE tag_id = ?',
        [into, id],
      );
    }
    await remove(id);
  });

  @override
  Future<void> remove(int id) async {
    await (_db.delete(_db.tags)..where((t) => t.id.equals(id))).go();
    _db.markTablesUpdated([_db.tags, _db.taskTags, _db.noteTags]);
  }

  Future<Set<int>> _resolve(List<String> names) async {
    final ids = <int>{};
    for (final raw in names) {
      final name = raw.trim();
      if (name.isEmpty) continue;
      final existing = await (_db.select(
        _db.tags,
      )..where((t) => t.name.equals(name))).getSingleOrNull();
      ids.add(
        existing?.id ?? await _db.into(_db.tags).insert(TagsCompanion.insert(name: name)),
      );
    }
    return ids;
  }
}
