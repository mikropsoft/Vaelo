import 'dart:typed_data';

import '../../../core/domain/hue.dart';
import '../../../core/utils/typed_text.dart';
import '../../tasks/domain/task.dart' show Tag;

enum NoteKind { text, checklist }

class Note {
  const Note({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.plainText,
    required this.categoryId,
    required this.hue,
    required this.pinned,
    required this.favorite,
    required this.archivedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final NoteKind kind;
  final String title;

  /// Serialized rich text, see `RichDocument`.
  final String body;

  /// The same content without formatting, for search and previews.
  final String plainText;
  final int? categoryId;
  final Hue? hue;
  final bool pinned;
  final bool favorite;
  final DateTime? archivedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isArchived => archivedAt != null;
}

class NoteCheck {
  const NoteCheck({
    required this.id,
    required this.noteId,
    required this.content,
    required this.done,
    required this.sortOrder,
  });

  final int id;
  final int noteId;
  final String content;
  final bool done;
  final int sortOrder;
}

/// A picture in a note. What it shows is loaded on its own, see
/// [NoteRepository.photo].
class NotePhoto {
  const NotePhoto({
    required this.id,
    required this.noteId,
    required this.width,
    required this.height,
    required this.sortOrder,
  });

  final int id;
  final int noteId;
  final int width;
  final int height;
  final int sortOrder;

  double get aspect => width / height;
}

/// A picture on its way into a note, already made smaller.
class PhotoDraft {
  const PhotoDraft({
    required this.content,
    required this.width,
    required this.height,
    this.sortOrder,
  });
  final Uint8List content;
  final int width;
  final int height;

  /// Null for a place at the end.
  final int? sortOrder;
}

class NoteItem {
  const NoteItem({
    required this.note,
    this.checks = const [],
    this.tags = const [],
    this.photos = const [],
  });

  /// Every photo makes the backups larger.
  static const maxPhotos = 20;

  final Note note;
  final List<NoteCheck> checks;
  final List<Tag> tags;
  final List<NotePhoto> photos;

  int get id => note.id;

  bool get isBlank =>
      photos.isEmpty &&
      note.title.trim().isEmpty &&
      note.plainText.trim().isEmpty &&
      checks.every((c) => c.content.trim().isEmpty);

  /// The title, or the first line for notes without one.
  String get label => note.title.isNotEmpty
      ? note.title
      : note.plainText.isNotEmpty
      ? note.plainText.split('\n').first
      : checks.firstOrNull?.content ?? '';

  List<String> get texts => [
    note.title,
    note.plainText,
    for (final check in checks) check.content,
    for (final tag in tags) tag.name,
  ];
}

class NoteCheckDraft {
  const NoteCheckDraft({required this.content, this.done = false});
  final String content;
  final bool done;

  @override
  bool operator ==(Object other) =>
      other is NoteCheckDraft && other.content == content && other.done == done;

  @override
  int get hashCode => Object.hash(content, done);
}

class NoteDraft {
  const NoteDraft({
    this.id,
    required this.kind,
    this.title = '',
    this.body = '',
    this.plainText = '',
    this.categoryId,
    this.hue,
    this.checks = const [],
    this.tags = const [],
  });

  /// [note] as it is.
  NoteDraft.of(NoteItem item)
    : this(
        id: item.id,
        kind: item.note.kind,
        title: item.note.title,
        body: item.note.body,
        plainText: item.note.plainText,
        categoryId: item.note.categoryId,
        hue: item.note.hue,
        checks: [
          for (final check in item.checks)
            NoteCheckDraft(content: check.content, done: check.done),
        ],
        tags: [for (final tag in item.tags) tag.name],
      );

  final int? id;
  final NoteKind kind;
  final String title;
  final String body;
  final String plainText;
  final int? categoryId;
  final Hue? hue;
  final List<NoteCheckDraft> checks;
  final List<String> tags;

  bool get isBlank =>
      title.trim().isEmpty &&
      plainText.isEmpty &&
      checks.every((c) => c.content.trim().isEmpty);

  NoteDraft withId(int? id) => NoteDraft(
    id: id,
    kind: kind,
    title: title,
    body: body,
    plainText: plainText,
    categoryId: categoryId,
    hue: hue,
    checks: checks,
    tags: tags,
  );
}

/// How the notes are arranged. Pinned ones stay on top of the others.
enum NoteOrder {
  edited,
  newest,
  title;

  List<NoteItem> arrange(Iterable<NoteItem> notes) => notes.toList()..sort(_compare);

  int _compare(NoteItem a, NoteItem b) {
    final first = switch (this) {
      edited => 0,
      newest => b.note.createdAt.compareTo(a.note.createdAt),
      title => _byTitle(_titleKey(a), _titleKey(b)),
    };
    if (first != 0) return first;
    final byEdit = b.note.updatedAt.compareTo(a.note.updatedAt);
    return byEdit != 0 ? byEdit : b.id.compareTo(a.id);
  }

  /// Notes without a word come last.
  static int _byTitle(String a, String b) =>
      a.isEmpty || b.isEmpty ? (a.isEmpty ? 1 : 0) - (b.isEmpty ? 1 : 0) : a.compareTo(b);

  /// Folding a title takes longer than comparing it, and is needed only once.
  static final _titles = Expando<String>();
  static String _titleKey(NoteItem item) => _titles[item] ??= searchKey(item.label.trim());
}

abstract interface class NoteRepository {
  Stream<List<NoteItem>> watchAll();

  Future<int> save(NoteDraft draft);
  Future<void> setCheckDone(int checkId, {required bool done});

  Future<NotePhoto> addPhoto(int noteId, PhotoDraft photo);

  /// What a picture shows, or null if it is gone.
  Future<Uint8List?> photo(int id);

  /// Takes a picture out and returns what it takes to put it back.
  Future<PhotoDraft?> removePhoto(int id);
  Future<void> setPinned(int id, {required bool pinned});
  Future<void> setFavorite(int id, {required bool favorite});
  Future<void> setArchived(int id, {required bool archived});

  /// Moves the note to the trash and returns its place there. A blank note
  /// leaves no trace.
  Future<int?> delete(int id);
}
