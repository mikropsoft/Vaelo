/// A word that belongs to tasks and notes.
class Tag {
  const Tag({required this.id, required this.name});
  final int id;
  final String name;
}

/// A tag and how often it is used.
typedef TagUse = ({Tag tag, int tasks, int notes});

abstract interface class TagRepository {
  Stream<List<TagUse>> watchUses();
  Future<void> rename(int id, String name);

  /// Gives everything with the tag [id] the tag [into] instead.
  Future<void> merge(int id, {required int into});

  /// Takes the tag away from everything. The tasks and notes stay.
  Future<void> remove(int id);
}
