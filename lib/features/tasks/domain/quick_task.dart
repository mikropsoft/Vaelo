import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';
import 'task.dart';

/// What a single line says about a new task: "Call Ada 18:30 #home !!".
///
/// Only signs that mean the same in every language are read.
class QuickTask {
  const QuickTask({
    required this.title,
    this.minutes,
    this.priority = TaskPriority.none,
    this.tags = const [],
  });

  factory QuickTask.read(String line) {
    final words = line.trim().split(_gap);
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
    // A line of nothing but signs is meant as it stands.
    if (rest.isEmpty) return QuickTask(title: line.trim());
    return QuickTask(
      title: rest.join(' '),
      minutes: minutes,
      priority: priority,
      tags: [...tags.values],
    );
  }

  final String title;
  final int? minutes;
  final TaskPriority priority;
  final List<String> tags;

  /// The day on which [minutes] come next.
  Day dayAfter(DateTime now) {
    final today = Day.of(now);
    return (minutes ?? 0) > now.hour * 60 + now.minute ? today : today.addDays(1);
  }

  bool get isPlain => minutes == null && priority == TaskPriority.none && tags.isEmpty;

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
