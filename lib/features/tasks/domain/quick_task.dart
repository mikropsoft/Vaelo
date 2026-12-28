import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';
import 'day_words.dart';
import 'task.dart';

/// What a single line says about a new task: "Call Ada tomorrow 18:30 #home !!".
///
/// Days are read in the user's language, everything else by signs that mean the
/// same in all of them.
class QuickTask {
  const QuickTask({
    required this.title,
    this.day,
    this.dayText,
    this.minutes,
    this.priority = TaskPriority.none,
    this.tags = const [],
  });

  /// Without [today] no day is read. The user may also say that the words of
  /// [notDay] belong to the title.
  factory QuickTask.read(
    String line, {
    DayWords words = const DayWords(),
    Day? today,
    String? notDay,
  }) {
    final (:day, :text, :rest) = _splitDay(line.trim().split(_gap), words, today, notDay);
    final quick = QuickTask._signs(rest, day, text);
    // A line of nothing but signs is meant as it stands.
    return quick.title.isEmpty ? QuickTask(title: line.trim()) : quick;
  }

  static ({Day? day, String? text, List<String> rest}) _splitDay(
    List<String> line,
    DayWords words,
    Day? today,
    String? notDay,
  ) {
    if (today != null) {
      for (var i = 0, next = 1; i < line.length; i = next, next = i + 1) {
        final found = words.find(line, i, today);
        if (found == null) continue;
        final text = line.sublist(i, i + found.length).join(' ');
        if (text == notDay) {
          next = i + found.length;
          continue;
        }
        return (
          day: found.day,
          text: text,
          rest: [...line.take(i), ...line.skip(i + found.length)],
        );
      }
    }
    return (day: null, text: null, rest: line);
  }

  factory QuickTask._signs(List<String> words, Day? day, String? dayText) {
    final rest = <String>[];
    final tags = <String, String>{};
    int? minutes;
    var priority = TaskPriority.none;
    for (var i = 0; i < words.length; i++) {
      final word = words[i];
      if (minutes == null) {
        final half = i + 1 < words.length ? _halfOf(words[i + 1]) : null;
        final time = _timeOf(word, half);
        if (time != null) {
          minutes = time;
          if (half != null) i++;
          continue;
        }
      }
      if (_priorities[word] case final level? when priority == TaskPriority.none) {
        priority = level;
      } else if (_tag.firstMatch(word)?[1] case final name?) {
        tags.putIfAbsent(searchKey(name), () => name);
      } else {
        rest.add(word);
      }
    }
    return QuickTask(
      title: rest.join(' '),
      day: day,
      dayText: dayText,
      minutes: minutes,
      priority: priority,
      tags: [...tags.values],
    );
  }

  final String title;
  final Day? day;

  /// The words that [day] was read from.
  final String? dayText;
  final int? minutes;
  final TaskPriority priority;
  final List<String> tags;

  /// The day on which [minutes] come next.
  Day dayAfter(DateTime now) {
    final today = Day.of(now);
    return (minutes ?? 0) > now.hour * 60 + now.minute ? today : today.addDays(1);
  }

  bool get isPlain =>
      day == null && minutes == null && priority == TaskPriority.none && tags.isEmpty;

  static final _gap = RegExp(r'\s+');
  static const _priorities = {
    '!': TaskPriority.low,
    '!!': TaskPriority.medium,
    '!!!': TaskPriority.high,
  };

  /// A number alone, as in "#1", rather counts something.
  static final _tag = RegExp(r'^#(?=.*\p{L})([\p{L}\p{M}\p{N}_-]{1,24})[.,;]?$', unicode: true);
  static final _time = RegExp(r'^(\d{1,2})[:h：](\d{2})([ap]m)?[.,;]?$', caseSensitive: false);
  static final _hour = RegExp(r'^(\d{1,2})([ap]m)[.,;]?$', caseSensitive: false);
  static final _half = RegExp(r'^([ap])\.?m\.?$', caseSensitive: false);

  static String? _halfOf(String word) => _half.firstMatch(word)?[1]?.toLowerCase();

  static int? _timeOf(String word, String? halfAfter) {
    final text = asciiDigits(word);
    final time = _time.firstMatch(text);
    final hourOnly = time == null ? _hour.firstMatch(text) : null;
    if (time == null && hourOnly == null) return null;
    final half = (time?[3] ?? hourOnly?[2])?.toLowerCase()[0] ?? halfAfter;
    var hour = int.parse((time ?? hourOnly)![1]!);
    final minute = time == null ? 0 : int.parse(time[2]!);
    if (half != null) {
      if (hour < 1 || hour > 12) return null;
      hour = hour % 12 + (half == 'p' ? 12 : 0);
    }
    return hour > 23 || minute > 59 ? null : hour * 60 + minute;
  }
}
