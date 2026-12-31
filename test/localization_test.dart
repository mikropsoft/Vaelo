import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/l10n/l10n.dart';

/// The plural forms a language needs besides `other`. A number that never
/// changes the words around it may also have `other` alone.
const _pluralForms = {
  'ar': {'one', 'two', 'few', 'many'},
  'cs': {'one', 'few', 'many'},
  'hr': {'one', 'few'},
  'pl': {'one', 'few', 'many'},
  'ro': {'one', 'few'},
  'ru': {'one', 'few', 'many'},
  'sk': {'one', 'few', 'many'},
  'uk': {'one', 'few', 'many'},
};

/// Texts that only ever count from two.
const _neverOne = {
  'notifyHabitStreak',
  'tasksRepeatDays',
  'tasksRepeatWeeks',
  'tasksRepeatMonths', //
  'tasksRepeatYears',
  'habitsLabelInterval',
  'achManyTitle',
  'timelineHabitStreak',
};

/// Placeholders for the languages that need them. Others leave them out.
const _optional = {
  'tasksRepeatNth': {'day'},
};

/// Guards that keep Vaelo easy to translate.
void main() {
  final arb =
      jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync()) as Map<String, dynamic>;
  final keys = arb.keys.where((key) => !key.startsWith('@')).toList();
  final sources = [
    for (final file in Directory('lib').listSync(recursive: true).whereType<File>())
      if (file.path.endsWith('.dart') &&
          !file.path.endsWith('.g.dart') &&
          !file.path.contains('l10n${Platform.pathSeparator}generated'))
        (path: file.path, code: file.readAsStringSync()),
  ];

  test('every text explains itself to translators', () {
    final placeholder = RegExp(r'\{(\w+)[,}]');
    for (final key in keys) {
      final meta = arb['@$key'] as Map<String, dynamic>?;
      expect(meta?['description'], isNotEmpty, reason: '$key has no description');
      final declared = (meta!['placeholders'] as Map<String, dynamic>? ?? {}).keys.toSet();
      final used = placeholder
          .allMatches(arb[key] as String)
          .map((match) => match.group(1)!)
          .where(declared.contains)
          .toSet();
      expect(
        used,
        declared.difference(_optional[key] ?? const {}),
        reason: '$key declares placeholders it does not use',
      );
    }
  });

  group('every language', () {
    final translations = {
      for (final file in Directory('lib/l10n').listSync().whereType<File>())
        RegExp(r'app_(\w+)\.arb$').firstMatch(file.path)!.group(1)!:
            jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
    };
    final placeholder = RegExp(r'\{(\w+)[,}]');
    final plural = RegExp(r'\{\w+, plural, ((?:[=\w]+\{(?:[^{}]|\{\w+\})*\} ?)+)\}');
    final form = RegExp(r'([=\w]+)\{(?:[^{}]|\{\w+\})*\}');

    Set<String> namesIn(String key, String text) {
      final declared =
          (arb['@$key'] as Map<String, dynamic>)['placeholders'] as Map<String, dynamic>?;
      return {
        for (final match in placeholder.allMatches(text))
          if (match.group(1) case final name? when declared?.containsKey(name) ?? false) name,
      };
    }

    test('is offered in the app', () {
      expect(AppLocalizations.supportedLocales.map(localeCodeOf).toSet(), {
        ...translations.keys,
      });
    });

    test('has every text and every placeholder', () {
      for (final MapEntry(key: code, value: texts) in translations.entries) {
        expect(texts.keys.where((key) => !key.startsWith('@')).toSet(), {
          ...keys,
        }, reason: code);
        for (final key in keys) {
          final text = texts[key] as String;
          expect(text.trim(), isNotEmpty, reason: '$code: $key');
          expect(
            namesIn(key, text).difference(_optional[key] ?? const {}),
            namesIn(key, arb[key] as String),
            reason: '$code: $key',
          );
        }
      }
    });

    test('has the plural forms it needs', () {
      const names = {'=0': 'zero', '=1': 'one', '=2': 'two'};
      for (final MapEntry(key: code, value: texts) in translations.entries) {
        for (final key in keys) {
          for (final match in plural.allMatches(texts[key] as String)) {
            final forms = {
              for (final part in form.allMatches(match.group(1)!))
                names[part.group(1)] ?? part.group(1)!,
              if (_neverOne.contains(key)) 'one',
            };
            expect(forms, contains('other'), reason: '$code: $key');
            if (form.allMatches(match.group(1)!).length == 1) continue;
            expect(forms, containsAll(_pluralForms[code] ?? const {}), reason: '$code: $key');
          }
        }
      }
    });
  });

  test('the widgets have a name in every language', () {
    const folders = {
      'en': 'values',
      'id': 'values-in',
      'no': 'values-nb',
      'zh_Hant': 'values-zh-rTW',
    };
    for (final file in Directory('lib/l10n').listSync().whereType<File>()) {
      final code = RegExp(r'app_(\w+)\.arb$').firstMatch(file.path)!.group(1)!;
      final texts = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final names = File(
        'android/app/src/main/res/${folders[code] ?? 'values-$code'}/strings.xml',
      ).readAsStringSync();
      for (final MapEntry(key: name, value: text) in {
        'widget_habits': 'navHabits',
        'widget_events': 'moduleCalendar',
        'widget_budget': 'financeBudgets',
        'preview_today': 'dayToday',
        'preview_event_1': 'sampleEventDentist',
        'preview_budget_1': 'categoryGroceries',
      }.entries) {
        final plain = '${texts[text]}'.replaceAll('&', '&amp;').replaceAll("'", r"\'");
        expect(names, contains('"$name">$plain<'), reason: code);
      }
      expect(names, matches(RegExp('"widget_quick_add">[^<]+<')), reason: code);
      expect('<string '.allMatches(names), hasLength(code == 'en' ? 16 : 15), reason: code);
    }
  });

  test('no text is left over', () {
    final code = sources.map((s) => s.code).join('\n');
    final unused = keys.where((key) => !RegExp('\\b$key\\b').hasMatch(code));
    expect(unused, isEmpty);
  });

  test('widgets take their words from the translations', () {
    final literal = RegExp(
      r"""(Text\(\s*|\b(label|title|hint|message|detail|semanticsLabel): )'[^'$]*[A-Za-z]{2,}""",
    );
    for (final source in sources) {
      final found = literal.allMatches(source.code).map((match) => match.group(0));
      expect(found, isEmpty, reason: source.path);
    }
  });

  test('nothing depends on Material or Cupertino', () {
    for (final source in sources) {
      expect(
        source.code,
        isNot(contains('package:flutter/material.dart')),
        reason: source.path,
      );
      expect(
        source.code,
        isNot(contains('package:flutter/cupertino.dart')),
        reason: source.path,
      );
    }
  });
}
