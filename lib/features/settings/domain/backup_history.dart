import '../../../core/domain/day.dart';

/// Which of the automatic copies stay: the newest [days], then the last one of
/// each of the newest [weeks] and [months]. A mistake that nobody noticed for a
/// while can still be undone that way.
abstract final class BackupHistory {
  static const days = 7;
  static const weeks = 4;
  static const months = 6;

  static final _name = RegExp(r'^vaelo-auto-(\d{4}-\d{2}-\d{2})\.(json|vaelo)$');

  static String nameFor(Day day, String extension) => 'vaelo-auto-${day.iso}.$extension';

  /// Whether there is a copy at all.
  static bool holdsCopy(Iterable<String> names) => names.any(_name.hasMatch);

  /// The copies among [names] that are no longer needed. Files that Vaelo has
  /// not made are never among them.
  static List<String> outdated(Iterable<String> names) {
    final copies = {
      for (final name in names)
        if (_name.firstMatch(name) case final match?) name: ?Day.tryParse(match[1]!),
    };
    final newestFirst = copies.values.toSet().toList()..sort((a, b) => b.compareTo(a));
    final kept = {
      ...newestFirst.take(days),
      ..._lastOfEach(newestFirst, (day) => day.startOfWeek()).take(weeks),
      ..._lastOfEach(newestFirst, (day) => day.startOfMonth).take(months),
    };
    return [
      for (final MapEntry(key: name, value: day) in copies.entries)
        if (!kept.contains(day)) name,
    ]..sort();
  }

  static Iterable<Day> _lastOfEach(List<Day> newestFirst, Day Function(Day day) span) {
    final last = <Day, Day>{};
    for (final day in newestFirst) {
      last.putIfAbsent(span(day), () => day);
    }
    return last.values;
  }
}
