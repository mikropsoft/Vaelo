import 'failures.dart';

enum TrashKind {
  task,
  habit,
  goal,
  note,
  event,
  entry,
  subscription,
  journal,
  focus,
  intention,
  category,
}

/// Something the user deleted. [content] holds its rows as JSON.
class TrashItem {
  const TrashItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.content,
    required this.schema,
    required this.deletedAt,
  });

  /// How long deleted things can be brought back.
  static const keepDays = 30;

  final int id;
  final TrashKind kind;
  final String title;
  final String content;
  final int schema;
  final DateTime deletedAt;
}

abstract interface class TrashRepository {
  Stream<List<TrashItem>> watchAll();

  /// Puts something back where it was. Throws a [RestoreConflict] if its place
  /// was taken.
  Future<void> restore(int id);
  Future<void> empty();

  /// Removes what has been here for longer than [TrashItem.keepDays].
  Future<void> dropOld();
}
