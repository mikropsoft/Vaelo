import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/photo_rows.dart';
import '../../../core/database/row_memory.dart';
import '../../../core/database/tag_store.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/photo.dart';
import '../../../core/domain/tag.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../domain/note.dart';

class DriftNoteRepository implements NoteRepository {
  DriftNoteRepository(this._db, this._clock)
    : _tags = TagStore(_db),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final TagStore _tags;
  final TrashStore _trash;
  late final _notes = RowMemory(_db, _db.notes, orderBy: 'pinned DESC, updated_at DESC');
  late final _checks = RowMemory(_db, _db.noteChecks, orderBy: 'sort_order');
  late final _photos = PhotoRows(_db, _db.notePhotos, owner: 'note_id');

  @override
  Stream<List<NoteItem>> watchAll() => _db.observe(
    [_db.notes, _db.noteChecks, _db.notePhotos, _db.tags, _db.noteTags],
    () => _db.transaction(() async {
      final notes = await _notes.load();
      final checks = await _checks.load();
      final photos = await _photosOf();
      final links = await _db.select(_db.noteTags).join([
        innerJoin(_db.tags, _db.tags.id.equalsExp(_db.noteTags.tagId)),
      ]).get();
      final checksByNote = checks.groupListsBy((c) => c.noteId);
      final photosByNote = photos.groupListsBy((p) => p.noteId);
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
            photos: photosByNote[note.id] ?? const [],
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
    // A note that was deleted while someone still writes in it begins anew.
    final old = draft.id;
    if (old != null) await _db.claim('notes', old);
    final int id;
    if (old != null && await _write(old, fields) > 0) {
      id = old;
    } else {
      id = await _db
          .into(_db.notes)
          .insert(
            fields.copyWith(
              pinned: const Value(false),
              favorite: const Value(false),
              createdAt: Value(now),
            ),
          );
    }

    await _saveChecks(id, draft.checks);
    await _tags.setNoteTags(id, draft.tags);
    return id;
  });

  @override
  Future<int?> duplicate(int id) => _db.transaction(() async {
    final note = await (_db.select(_db.notes)..where((n) => n.id.equals(id))).getSingleOrNull();
    if (note == null) return null;
    final checks =
        await (_db.select(_db.noteChecks)
              ..where((c) => c.noteId.equals(id))
              ..orderBy([(c) => OrderingTerm(expression: c.sortOrder)]))
            .get();
    final item = NoteItem(note: note, checks: checks);
    final copy = await save(NoteDraft.of(item).withId(null));
    await _tags.setNoteTags(copy, await _tags.noteTags(id));
    final now = _clock().toUtc();
    for (final photo in await _photosOf(id: id)) {
      await _photos.add(
        copy,
        PhotoDraft(
          content: (await _photos.content(photo.id))!,
          width: photo.width,
          height: photo.height,
          sortOrder: photo.sortOrder,
        ),
        now,
      );
    }
    return copy;
  });

  /// The editor does not know the rows its lines came from. A line keeps its
  /// row as long as its words are the same, and the others take what is left in
  /// order, so ticking one off from elsewhere never misses.
  Future<void> _saveChecks(int noteId, List<NoteCheckDraft> drafts) async {
    final wanted = [
      for (final draft in drafts)
        if (draft.content.trim() case final content when content.isNotEmpty)
          (content: content, done: draft.done),
    ];
    final free =
        await (_db.select(_db.noteChecks)
              ..where((c) => c.noteId.equals(noteId))
              ..orderBy([(c) => OrderingTerm(expression: c.sortOrder)]))
            .get();
    final rows = <int, NoteCheck>{};
    for (final (index, line) in wanted.indexed) {
      final same = free.indexWhere((row) => row.content == line.content);
      if (same >= 0) rows[index] = free.removeAt(same);
    }
    for (final (index, line) in wanted.indexed) {
      final row = rows[index] ?? (free.isEmpty ? null : free.removeAt(0));
      if (row == null) {
        await _db
            .into(_db.noteChecks)
            .insert(
              NoteChecksCompanion.insert(
                noteId: noteId,
                content: line.content,
                done: line.done,
                sortOrder: index,
              ),
            );
      } else if (row.content != line.content ||
          row.done != line.done ||
          row.sortOrder != index) {
        await (_db.update(_db.noteChecks)..where((c) => c.id.equals(row.id))).write(
          NoteChecksCompanion(
            content: Value(line.content),
            done: Value(line.done),
            sortOrder: Value(index),
          ),
        );
      }
    }
    await (_db.delete(
      _db.noteChecks,
    )..where((c) => c.id.isIn([for (final row in free) row.id]))).go();
  }

  @override
  Future<void> setCheckDone(int checkId, {required bool done}) => (_db.update(
    _db.noteChecks,
  )..where((c) => c.id.equals(checkId))).write(NoteChecksCompanion(done: Value(done)));

  Future<List<NotePhoto>> _photosOf({int? id}) => _photos.list(
    ({required id, required owner, required width, required height, required sortOrder}) =>
        NotePhoto(id: id, noteId: owner, width: width, height: height, sortOrder: sortOrder),
    of: id,
  );

  @override
  Future<NotePhoto> addPhoto(int noteId, PhotoDraft photo) => _db.transaction(() async {
    final now = _clock().toUtc();
    final added = await _photos.add(noteId, photo, now);
    await _db.claim('notes', noteId);
    await _write(noteId, NotesCompanion(updatedAt: Value(now)));
    return NotePhoto(
      id: added.id,
      noteId: noteId,
      width: photo.width,
      height: photo.height,
      sortOrder: added.sortOrder,
    );
  });

  @override
  Future<Uint8List?> photo(int id) => _photos.content(id);

  @override
  Future<PhotoDraft?> removePhoto(int id) => _db.transaction(() async {
    final removed = await _photos.remove(id);
    if (removed == null) return null;
    await _write(removed.owner, NotesCompanion(updatedAt: Value(_clock().toUtc())));
    return removed.photo;
  });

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

  /// Returns how many notes there are with this [id], which is one or none.
  Future<int> _write(int id, NotesCompanion fields) =>
      (_db.update(_db.notes)..where((n) => n.id.equals(id))).write(fields);

  @override
  Future<int?> delete(int id) async {
    final row = await (_db.select(_db.notes)..where((n) => n.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final checks =
        await (_db.select(_db.noteChecks)
              ..where((c) => c.noteId.equals(id))
              ..orderBy([(c) => OrderingTerm(expression: c.sortOrder)]))
            .get();
    final note = NoteItem(
      note: row,
      checks: checks,
      photos: await _photosOf(id: id),
    );
    if (!note.isBlank) return _trash.discard(TrashKind.note, id, title: note.label);
    await _db.transaction(() async {
      await (_db.delete(_db.notes)..where((n) => n.id.equals(id))).go();
      await _tags.prune();
    });
    return null;
  }
}
