import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';

/// Finds the day in a line of typed words, in one language.
class DayWords {
  const DayWords({
    this.phrases = const {},
    this.before = const {},
    this.after = const {},
    this.months = const {},
    this.monthFirst = false,
    this.dotted = false,
  });

  /// Reads the text `tasksQuickDays` of a language. [months] are the whole
  /// names of the months and [pattern] is how it writes a date in numbers.
  factory DayWords.parse(
    String text, {
    Map<String, int> months = const {},
    String pattern = '',
  }) {
    final groups = groupsOf(text);
    return DayWords(
      before: {...groups[0]},
      after: {...groups[1]},
      phrases: {
        for (final (index, group) in groups.skip(2).indexed)
          for (final words in group) words: index,
      },
      months: {for (final MapEntry(:key, :value) in months.entries) _key(key): value},
      monthFirst: pattern.startsWith('M'),
      dotted: pattern.contains('.'),
    );
  }

  /// How many groups of words [DayWords.parse] expects: the two around a day,
  /// today and the two days after it, and Monday to Sunday.
  static const groups = 12;

  /// 0 to 2 for today and the days after it, 3 to 9 for Monday to Sunday.
  final Map<String, int> phrases;

  /// Next to these a day is a part of the title, as in "every Monday".
  final Set<String> before;
  final Set<String> after;
  final Map<String, int> months;

  /// Whether the month comes first in a date like 12/24/2026.
  final bool monthFirst;

  /// Whether 24.12. is a date.
  final bool dotted;

  static const _longest = 4;
  static const _mostYears = 10;

  static final _end = RegExp(r'[.,;:!?،。、]+$');
  static final _gap = RegExp(r'\s+');
  static final _apostrophe = RegExp('[’‘ʼ`´]');
  static final _digits = RegExp(r'^\d+$');
  static final _iso = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})$');
  static final _numbers = RegExp(r'^(\d{1,2})([./-])(\d{1,2})\2(\d{4})$');
  static final _short = RegExp(r'^(\d{1,2})\.(\d{1,2})\.$');
  static final _signs = RegExp(r'^(?:(\d{4})年)?(\d{1,2})月(\d{1,2})日$');
  static final _dayOfMonth = RegExp(r'^(\d{1,2})(?:\.|st|nd|rd|th|er|º|일)?$');
  static final _year = RegExp(r'^(\d{4})(?:\.|년)?$');

  static String _key(String words) =>
      searchKey(words.replaceAll(_apostrophe, "'")).trim().split(_gap).join(' ');

  static String _plain(String word) => _key(word.replaceAll(_end, ''));

  /// Reads groups of words, split by |, with commas between those of a group.
  static List<List<String>> groupsOf(String text) => [
    for (final group in text.split('|'))
      [
        for (final words in group.split(','))
          if (_key(words) case final key when key.isNotEmpty) key,
      ],
  ];

  /// How [words] are compared: without the signs behind them, in one spelling.
  static String keyOf(Iterable<String> words) => _plain(words.join(' '));

  /// The day that begins at [at] in [words] and how many of them it takes.
  ({Day day, int length})? find(List<String> words, int at, Day today) =>
      _phrase(words, at, today) ?? _date(words, at, today);

  ({Day day, int length})? _phrase(List<String> words, int at, Day today) {
    for (var length = _longest; length > 0; length--) {
      if (at + length > words.length) continue;
      final index = phrases[_plain(words.sublist(at, at + length).join(' '))];
      if (index == null) continue;
      final previous = at == 0 ? '' : _plain(words[at - 1]);
      final next = at + length == words.length ? '' : _plain(words[at + length]);
      // A number counts what follows: "3 luni" are three months in Romanian.
      if (before.contains(previous) || after.contains(next) || _digits.hasMatch(previous)) {
        return null;
      }
      final day = index < 3
          ? today.addDays(index)
          : today.addDays((index - 2 - today.weekday - 1) % 7 + 1);
      return (day: day, length: length);
    }
    return null;
  }

  ({Day day, int length})? _date(List<String> words, int at, Day today) {
    final word = asciiDigits(words[at]);
    final bare = word.replaceAll(_end, '');
    ({Day day, int length})? on(int? year, int month, int day, [int length = 1]) {
      final found = _next(today, year, month, day);
      return found == null ? null : (day: found, length: length);
    }

    if (_iso.firstMatch(bare) case final m?) {
      return on(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
    }
    if (_signs.firstMatch(bare) case final m?) {
      return on(m[1] == null ? null : int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
    }
    if (_numbers.firstMatch(bare) case final m?) {
      final (first, second) = (int.parse(m[1]!), int.parse(m[3]!));
      final flip = monthFirst && m[2] == '/';
      return on(int.parse(m[4]!), flip ? first : second, flip ? second : first);
    }
    if (_short.firstMatch(word) case final m? when dotted) {
      return on(null, int.parse(m[2]!), int.parse(m[1]!));
    }
    return _written(words, at, on);
  }

  /// "24 December 2026", "December 24", "24 de diciembre", "12월 24일".
  ({Day day, int length})? _written(
    List<String> words,
    int at,
    ({Day day, int length})? Function(int? year, int month, int day, int length) on,
  ) {
    int? dayAt(int i) => i >= words.length
        ? null
        : switch (_dayOfMonth.firstMatch(_plainNumber(words[i]))) {
            final m? => int.parse(m[1]!),
            _ => null,
          };
    ({int month, int length})? monthAt(int i) {
      for (var length = 2; length > 0; length--) {
        if (i + length > words.length) continue;
        final month = months[_plain(asciiDigits(words.sublist(i, i + length).join(' ')))];
        if (month != null) return (month: month, length: length);
      }
      return null;
    }

    ({Day day, int length})? whole(int month, int day, int length) {
      final next = at + length;
      final year = next < words.length ? _year.firstMatch(_plainNumber(words[next])) : null;
      return (year == null ? null : on(int.parse(year[1]!), month, day, length + 1)) ??
          on(null, month, day, length);
    }

    if (dayAt(at) case final day?) {
      final between =
          at + 1 < words.length && const {'de', 'of'}.contains(_plain(words[at + 1]));
      final from = at + (between ? 2 : 1);
      if (monthAt(from) case (:final month, :final length)?) {
        return whole(month, day, from - at + length);
      }
    }
    if (monthAt(at) case (:final month, :final length)?) {
      if (dayAt(at + length) case final day?) return whole(month, day, length + 1);
    }
    return null;
  }

  static String _plainNumber(String word) =>
      asciiDigits(word).toLowerCase().replaceAll(RegExp(r'[,;:]+$'), '');

  /// Without a [year], the next time there is such a day. What has passed or is
  /// far away is rather about something else.
  static Day? _next(Day today, int? year, int month, int day) {
    if (month < 1 || month > 12 || day < 1) return null;
    for (final y in year == null ? [today.year, today.year + 1] : [year]) {
      if (day > Day.daysInMonth(y, month)) continue;
      final found = Day(y, month, day);
      if (!found.isBefore(today) && y <= today.year + _mostYears) return found;
    }
    return null;
  }
}
