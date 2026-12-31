import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/features/tasks/domain/day_words.dart';
import 'package:vaelo/features/tasks/domain/quick_task.dart';
import 'package:vaelo/features/tasks/domain/repeat_words.dart';
import 'package:vaelo/l10n/generated/app_localizations.dart';

void main() {
  final today = Day(2026, 12, 30);
  final l10n = lookupAppLocalizations(const Locale('en'));
  final days = DayWords.parse(l10n.tasksQuickDays);
  final repeats = RepeatWords.parse(l10n.tasksQuickRepeats);

  QuickTask read(String line, {String? notRepeat}) =>
      QuickTask.read(line, words: days, repeats: repeats, today: today, notRepeat: notRepeat);

  test('a rhythm in the line makes the task repeat', () {
    final quick = read('Water the plants every monday 18:30');
    expect(quick.title, 'Water the plants');
    expect(quick.repeat?.weekdays, {DateTime.monday});
    final draft = quick.draft(DateTime(2026, 12, 30, 12));
    expect(draft.dueDay, Day(2027, 1, 4));
    expect(draft.dueMinutes, 18 * 60 + 30);

    Recurrence? repeat(String rhythm) => read('Stretch $rhythm').repeat;
    expect(repeat('daily')?.unit, RecurrenceUnit.daily);
    expect(repeat('every weekday')?.weekdays, {1, 2, 3, 4, 5});
    expect(repeat('every 3 days')?.interval, 3);
    expect(repeat('every 2 weeks')?.unit, RecurrenceUnit.weekly);
    expect(repeat('every 0 days'), isNull);
    expect(repeat('every now and then'), isNull);
  });

  test('a rhythm can belong to the title', () {
    final quick = read('Read The Daily');
    expect(quick.repeat?.unit, RecurrenceUnit.daily);
    final kept = read('Read The Daily', notRepeat: quick.repeatText);
    expect((kept.title, kept.repeat), ('Read The Daily', null));
  });

  test('every language names all rhythms', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final text = lookupAppLocalizations(locale).tasksQuickRepeats;
      expect(DayWords.groupsOf(text), hasLength(RepeatWords.groups), reason: '$locale');
      expect('#'.allMatches(text).length, greaterThanOrEqualTo(3), reason: '$locale');
    }
  });

  test('a number may stand inside a word', () {
    Recurrence? repeat(String language, String rhythm) =>
        RepeatWords.parse(lookupAppLocalizations(Locale(language)).tasksQuickRepeats)
            .find(rhythm.split(' '), 0)
            ?.repeat;

    for (final (language, rhythm) in [
      ('zh', '每3天'),
      ('zh', '每 3 天'),
      ('ja', '3日ごと'),
      ('ko', '3일마다'),
      ('ar', 'كل ٣ أيام'),
    ]) {
      final found = repeat(language, rhythm);
      expect((found?.unit, found?.interval), (RecurrenceUnit.daily, 3), reason: rhythm);
    }
    expect(repeat('zh', '每12个月')?.interval, 12);
    expect(repeat('zh', '每2026天'), isNull);
  });

  test('the help shows a rhythm that works in its language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final words = l10n.tasksQuickHelp('9:00').split(RegExp(r'[\s“”„‘’«»「」,،、]+'));
      final repeats = RepeatWords.parse(l10n.tasksQuickRepeats);
      final found = [
        for (var at = 0; at < words.length; at++) ?repeats.find(words, at)?.repeat,
      ];
      expect(
        {for (final repeat in found) ...repeat.weekdays},
        {DateTime.monday},
        reason: '$locale',
      );
    }
  });
}
