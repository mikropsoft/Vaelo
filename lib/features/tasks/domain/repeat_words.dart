import '../../../core/domain/recurrence.dart';
import '../../../core/utils/typed_text.dart';
import 'day_words.dart';

/// Finds a rhythm such as "every Monday" in a line of typed words, in one
/// language.
class RepeatWords {
  const RepeatWords([this._phrases = const {}]);

  /// Reads the text `tasksQuickRepeats` of a language.
  factory RepeatWords.parse(String text) => RepeatWords({
    for (final (index, group) in DayWords.groupsOf(text).indexed)
      for (final words in group) words: index,
  });

  /// How many groups of words [RepeatWords.parse] expects: every day, week,
  /// month, year and working day, Monday to Sunday, and with # for a number
  /// every so many days, weeks and months.
  static const groups = 15;

  final Map<String, int> _phrases;

  static const _longest = 6;
  static final _number = RegExp(r'(?<!\d)\d{1,2}(?!\d)');

  /// The rhythm that begins at [at] in [words] and how many of them it takes.
  ({Recurrence repeat, int length})? find(List<String> words, int at) {
    if (_phrases.isEmpty) return null;
    for (var length = _longest; length > 0; length--) {
      if (at + length > words.length) continue;
      final part = asciiDigits(words.sublist(at, at + length).join(' '));
      final index = _phrases[DayWords.keyOf(part.replaceFirst(_number, '#').split(' '))];
      final number = int.parse(_number.stringMatch(part) ?? '1');
      if (index == null || number == 0) continue;
      return (repeat: _rule(index, number), length: length);
    }
    return null;
  }

  static Recurrence _rule(int index, int number) => switch (index) {
    0 => const Recurrence(unit: RecurrenceUnit.daily),
    1 => const Recurrence(unit: RecurrenceUnit.weekly),
    2 => const Recurrence(unit: RecurrenceUnit.monthly),
    3 => const Recurrence(unit: RecurrenceUnit.yearly),
    4 => const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1, 2, 3, 4, 5}),
    < 12 => Recurrence(unit: RecurrenceUnit.weekly, weekdays: {index - 4}),
    12 => Recurrence(unit: RecurrenceUnit.daily, interval: number),
    13 => Recurrence(unit: RecurrenceUnit.weekly, interval: number),
    _ => Recurrence(unit: RecurrenceUnit.monthly, interval: number),
  };
}
