import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/tag_store.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../tasks/domain/task.dart' show Tag;
import '../domain/note.dart';

class DriftNoteRepository implements NoteRepository {
  DriftNoteRepository(this._db, this._clock)
    : _tags = TagStore(_db),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final TagStore _tags;
  final TrashStore _trash;

  @override
  Stream<List<NoteItem>> watchAll() => _db.observe(
    [_db.notes, _db.noteChecks, _db.tags, _db.noteTags],
    () => _db.transaction(() async {
      final notes =
          await (_db.select(_db.notes)..orderBy([
                (n) => OrderingTerm.desc(n.pinned),
                (n) => OrderingTerm.desc(n.updatedAt),
              ]))
              .get();
      final checks = await (_db.select(
        _db.noteChecks,
      )..orderBy([(c) => OrderingTerm(expression: c.sortOrder)])).get();
      final links = await _db.select(_db.noteTags).join([
        innerJoin(_db.tags, _db.tags.id.equalsExp(_db.noteTags.tagId)),
      ]).get();
      final checksByNote = checks.groupListsBy((c) => c.noteId);
      final tagsByNote = <int, List<Tag>>{};
      for (final row in links) {
        tagsByNote
            .putIfAbsent(row.readTable(_db.noteTags).noteId, () => [])
            .add(row.readTable(_db.tags));
      }
      return [
        for (final note in notes)
          NoteItem(
            note: note,
            checks: checksByNote[note.id] ?? const [],
            tags: tagsByNote[note.id] ?? const [],
          ),
      ];
    }),
  );

  @override
  Future<int> save(NoteDraft draft) => _db.transaction(() async {
    final now = _clock().toUtc();
    final fields = NotesCompanion(
      kind: Value(draft.kind),
      title: Value(draft.title.trim()),
      body: Value(draft.body),
      plainText: Value(draft.plainText),
      categoryId: Value(draft.categoryId),
      hue: Value(draft.hue),
      updatedAt: Value(now),
    );
    final int id;
    if (draft.id == null) {
      id = await _db
          .into(_db.notes)
          .insert(
            fields.copyWith(
              pinned: const Value(false),
              favorite: const Value(false),
              createdAt: Value(now),
            ),
          );
    } else {
      id = draft.id!;
      await _db.claim('notes', id);
      await (_db.update(_db.notes)..where((n) => n.id.equals(id))).write(fields);
    }

    await (_db.delete(_db.noteChecks)..where((c) => c.noteId.equals(id))).go();
    final checks = draft.checks.where((c) => c.content.trim().isNotEmpty).toList();
    for (final (index, check) in checks.indexed) {
      await _db
          .into(_db.noteChecks)
          .insert(
            NoteChecksCompanion.insert(
              noteId: id,
              content: check.content.trim(),
              done: check.done,
              sortOrder: index,
            ),
          );
    }
    await _tags.setNoteTags(id, draft.tags);
    return id;
  });

  @override
  Future<void> setCheckDone(int checkId, {required bool done}) => (_db.update(
    _db.noteChecks,
  )..where((c) => c.id.equals(checkId))).write(NoteChecksCompanion(done: Value(done)));

  @override
  Future<void> setPinned(int id, {required bool pinned}) =>
      _write(id, NotesCompanion(pinned: Value(pinned)));

  @override
  Future<void> setFavorite(int id, {required bool favorite}) =>
      _write(id, NotesCompanion(favorite: Value(favorite)));

  @override
  Future<void> setArchived(int id, {required bool archived}) => _write(
    id,
    NotesCompanion(
      archivedAt: Value(archived ? _clock().toUtc() : null),
      pinned: archived ? const Value(false) : const Value.absent(),
    ),
  );

  Future<void> _write(int id, NotesCompanion fields) =>
      (_db.update(_db.notes)..where((n) => n.id.equals(id))).write(fields);

  @override
  Future<int?> delete(int id) async {
    final note = (await watchAll().first).firstWhereOrNull((n) => n.id == id);
    if (note == null) return null;
    if (!note.isBlank) return _trash.discard(TrashKind.note, id, title: note.label);
    await _db.transaction(() async {
      await (_db.delete(_db.notes)..where((n) => n.id.equals(id))).go();
      await _tags.prune();
    });
    return null;
  }
}
