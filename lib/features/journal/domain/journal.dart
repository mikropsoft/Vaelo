import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';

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

class JournalItem {
  const JournalItem({required this.entry, this.answers = const []});

  final JournalEntry entry;
  final List<JournalAnswer> answers;

  bool matches(String query) {
    final search = TextSearch(query);
    return search.isEmpty ||
        search.matches(entry.highlight) ||
        search.matches(entry.reflection) ||
        answers.any((a) => search.matches(a.answer));
  }
}

class JournalDraft {
  const JournalDraft({
    required this.day,
    this.mood,
    this.rating,
    this.highlight = '',
    this.reflection = '',
    this.answers = const {},
  });

  final Day day;
  final Mood? mood;
  final int? rating;
  final String highlight;
  final String reflection;
  final Map<JournalPrompt, String> answers;

  bool get isBlank =>
      mood == null &&
      rating == null &&
      highlight.trim().isEmpty &&
      reflection.trim().isEmpty &&
      answers.values.every((a) => a.trim().isEmpty);
}

abstract interface class JournalRepository {
  Stream<List<JournalItem>> watchAll();

  /// One entry per day: saving a day again updates it.
  Future<void> save(JournalDraft draft);
  Future<void> setMood(Day day, Mood mood);

  /// Moves the entry to the trash and returns its place there.
  Future<int?> delete(int id);
}
