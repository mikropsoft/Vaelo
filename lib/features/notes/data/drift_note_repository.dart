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
    [_db.notes, _db.noteChecks, _db.notePhotos, _db.tags, _db.noteTags],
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
      final photos = await _photos();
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

  /// Everything about the pictures but what they show, for all notes or the
  /// one with the id [of].
  Future<List<NotePhoto>> _photos({int? of}) async {
    final p = _db.notePhotos;
    final query = _db.selectOnly(p)
      ..addColumns([p.id, p.noteId, p.width, p.height, p.sortOrder])
      ..orderBy([OrderingTerm(expression: p.sortOrder), OrderingTerm(expression: p.id)]);
    if (of != null) query.where(p.noteId.equals(of));
    final rows = await query.get();
    return [
      for (final row in rows)
        NotePhoto(
          id: row.read(p.id)!,
          noteId: row.read(p.noteId)!,
          width: row.read(p.width)!,
          height: row.read(p.height)!,
          sortOrder: row.read(p.sortOrder)!,
        ),
    ];
  }

  @override
  Future<NotePhoto> addPhoto(int noteId, PhotoDraft photo) => _db.transaction(() async {
    final now = _clock().toUtc();
    final last = _db.notePhotos.sortOrder.max();
    final row =
        await (_db.selectOnly(_db.notePhotos)
              ..addColumns([last])
              ..where(_db.notePhotos.noteId.equals(noteId)))
            .getSingle();
    final added = await _db
        .into(_db.notePhotos)
        .insertReturning(
          NotePhotosCompanion.insert(
            noteId: noteId,
            content: photo.content,
            width: photo.width,
            height: photo.height,
            sortOrder: photo.sortOrder ?? (row.read(last) ?? -1) + 1,
            createdAt: now,
          ),
        );
    await _db.claim('notes', noteId);
    await _write(noteId, NotesCompanion(updatedAt: Value(now)));
    return added;
  });

  @override
  Future<Uint8List?> photo(int id) async {
    final content = _db.notePhotos.content;
    final row =
        await (_db.selectOnly(_db.notePhotos)
              ..addColumns([content])
              ..where(_db.notePhotos.id.equals(id)))
            .getSingleOrNull();
    return row?.read(content);
  }

  @override
  Future<PhotoDraft?> removePhoto(int id) => _db.transaction(() async {
    final p = _db.notePhotos;
    final row =
        await (_db.selectOnly(p)
              ..addColumns([p.noteId, p.content, p.width, p.height, p.sortOrder])
              ..where(p.id.equals(id)))
            .getSingleOrNull();
    if (row == null) return null;
    await (_db.delete(p)..where((photo) => photo.id.equals(id))).go();
    await _write(row.read(p.noteId)!, NotesCompanion(updatedAt: Value(_clock().toUtc())));
    return PhotoDraft(
      content: row.read(p.content)!,
      width: row.read(p.width)!,
      height: row.read(p.height)!,
      sortOrder: row.read(p.sortOrder),
    );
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
      photos: await _photos(of: id),
    );
    if (!note.isBlank) return _trash.discard(TrashKind.note, id, title: note.label);
    await _db.transaction(() async {
      await (_db.delete(_db.notes)..where((n) => n.id.equals(id))).go();
      await _tags.prune();
    });
    return null;
  }
}
