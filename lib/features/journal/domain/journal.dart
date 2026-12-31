import '../../../core/domain/day.dart';

enum Mood { rough, low, steady, good, radiant }

/// Questions the journal rotates through, three per day.
enum JournalPrompt {
  grateful,
  learned,
  proud,
  challenge,
  energy,
  kindness,
  differently,
  lookingForward,
  letGo;

  static List<JournalPrompt> forDay(Day day) {
    final start = day.epoch * 3 % values.length;
    return [for (var i = 0; i < 3; i++) values[(start + i) % values.length]];
  }
}

class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.day,
    required this.mood,
    required this.rating,
    required this.highlight,
    required this.reflection,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final Day day;
  final Mood? mood;

  /// How the day went overall, 1 to 10.
  final int? rating;
  final String highlight;
  final String reflection;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class JournalAnswer {
  const JournalAnswer({
    required this.id,
    required this.entryId,
    required this.prompt,
    required this.answer,
  });

  final int id;
  final int entryId;
  final JournalPrompt prompt;
  final String answer;
}

/// A question the user has added.
class JournalQuestion {
  const JournalQuestion({
    required this.id,
    required this.question,
    required this.sortOrder,
    required this.archivedAt,
    required this.createdAt,
  });

  final int id;
  final String question;
  final int sortOrder;

  /// When it was put aside. Its answers stay readable.
  final DateTime? archivedAt;
  final DateTime createdAt;

  bool get isArchived => archivedAt != null;
}

class OwnAnswer {
  const OwnAnswer({
    required this.id,
    required this.entryId,
    required this.questionId,
    required this.answer,
  });

  final int id;
  final int entryId;
  final int questionId;
  final String answer;
}

class JournalItem {
  const JournalItem({required this.entry, this.answers = const [], this.own = const []});

  final JournalEntry entry;
  final List<JournalAnswer> answers;

  /// Answers to the user's own questions, in the order of those.
  final List<({JournalQuestion question, String answer})> own;

  List<String> get texts => [
    entry.highlight,
    entry.reflection,
    for (final answer in answers) answer.answer,
    for (final own in own) own.answer,
  ];
}

class JournalDraft {
  const JournalDraft({
    required this.day,
    this.mood,
    this.rating,
    this.highlight = '',
    this.reflection = '',
    this.answers = const {},
    this.own = const {},
  });

  final Day day;
  final Mood? mood;
  final int? rating;
  final String highlight;
  final String reflection;
  final Map<JournalPrompt, String> answers;

  /// Answers to the user's own questions, by their number.
  final Map<int, String> own;

  bool get hasWords => [
    highlight,
    reflection,
    ...answers.values,
    ...own.values,
  ].any((text) => text.trim().isNotEmpty);

  bool get isBlank => mood == null && rating == null && !hasWords;
}

abstract interface class JournalRepository {
  Stream<List<JournalItem>> watchAll();

  /// One entry per day: saving a day again updates it.
  Future<void> save(JournalDraft draft);
  Future<void> setMood(Day day, Mood mood);

  /// The questions the user has added, in order, with those put aside.
  Stream<List<JournalQuestion>> watchQuestions();
  Future<int> addQuestion(String question);
  Future<void> renameQuestion(int id, String question);
  Future<void> reorderQuestions(List<int> orderedIds);

  /// Asks it no longer. One that was never answered is forgotten for good.
  Future<void> dropQuestion(int id);
  Future<void> reviveQuestion(int id);

  /// Moves the entry to the trash and returns its place there.
  Future<int?> delete(int id);
}
