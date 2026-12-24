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

class NoteItem {
  const NoteItem({required this.note, this.checks = const [], this.tags = const []});

  final Note note;
  final List<NoteCheck> checks;
  final List<Tag> tags;

  int get id => note.id;

  bool get isBlank =>
      note.title.trim().isEmpty &&
      note.plainText.trim().isEmpty &&
      checks.every((c) => c.content.trim().isEmpty);

  /// The title, or the first line for notes without one.
  String get label => note.title.isNotEmpty
      ? note.title
      : note.plainText.isNotEmpty
      ? note.plainText.split('\n').first
      : checks.firstOrNull?.content ?? '';

  bool matches(String query) {
    final search = TextSearch(query);
    return search.isEmpty ||
        search.matches(note.title) ||
        search.matches(note.plainText) ||
        checks.any((c) => search.matches(c.content)) ||
        tags.any((t) => search.matches(t.name));
  }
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

abstract interface class NoteRepository {
  Stream<List<NoteItem>> watchAll();

  Future<int> save(NoteDraft draft);
  Future<void> setCheckDone(int checkId, {required bool done});
  Future<void> setPinned(int id, {required bool pinned});
  Future<void> setFavorite(int id, {required bool favorite});
  Future<void> setArchived(int id, {required bool archived});

  /// Moves the note to the trash and returns its place there. A blank note
  /// leaves no trace.
  Future<int?> delete(int id);
}
