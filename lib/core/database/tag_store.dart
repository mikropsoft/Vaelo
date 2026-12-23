import 'package:drift/drift.dart';

import 'app_database.dart';

/// Shared tag handling for tasks and notes.
class TagStore {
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
