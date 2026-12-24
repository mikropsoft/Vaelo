import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/l10n/formats.dart';
import 'package:vaelo/core/l10n/locales.dart';
import 'package:vaelo/l10n/generated/app_localizations.dart';

void main() {
  Locale locale(String tag) => parseLocale(tag);

  test('every language survives being stored', () {
    for (final supported in AppLocalizations.supportedLocales) {
      expect(parseLocale(localeCodeOf(supported)), supported);
      expect(resolveLocale(localeCodeOf(supported), const []), supported);
    }
  });

  test('device languages find their translation', () {
    String? match(String tag) => switch (matchLocale(locale(tag))) {
      final found? => localeCodeOf(found),
      null => null,
    };
    expect(match('pt-BR'), 'pt');
    expect(match('nb-NO'), 'no');
    expect(match('nn-NO'), 'no');
    expect(match('zh-CN'), 'zh');
    expect(match('zh-Hans-HK'), 'zh');
    expect(match('zh-TW'), 'zh_Hant');
    expect(match('zh-HK'), 'zh_Hant');
    expect(match('zh-Hant-US'), 'zh_Hant');
    expect(match('sw-KE'), isNull);
  });

  test('the choice wins, then the device order, then English', () {
    final device = [locale('sw-KE'), locale('de-AT'), locale('fr-FR')];
    expect(resolveLocale('ar', device), const Locale('ar'));
    expect(resolveLocale(null, device), const Locale('de'));
    expect(resolveLocale('xx', device), const Locale('de'));
    expect(resolveLocale(null, [locale('sw-KE')]), const Locale('en'));
  });

  test('every language names itself once', () {
    expect(languages, hasLength(AppLocalizations.supportedLocales.length));
    expect(
      languages.map((l) => l.name).toSet(),
      hasLength(AppLocalizations.supportedLocales.length),
    );
    expect(languageName('tr'), 'Türkçe');
    expect(languageName(null), isNull);
  });

  test('the week begins as it does in the country', () {
    expect(suggestedFirstWeekday([locale('en-US')]), DateTime.sunday);
    expect(suggestedFirstWeekday([locale('en-GB')]), DateTime.monday);
    expect(suggestedFirstWeekday([locale('ar'), locale('ar-EG')]), DateTime.saturday);
    expect(suggestedFirstWeekday([locale('tr-TR')]), DateTime.monday);
    expect(suggestedFirstWeekday(const []), DateTime.monday);
  });

  test('the suggested currency fits the country and can be chosen', () {
    expect(suggestedCurrency([locale('de-CH')]), 'CHF');
    expect(suggestedCurrency([locale('en'), locale('tr-TR')]), 'TRY');
    expect(suggestedCurrency(const []), 'USD');
    for (final country in ['VN', 'ID', 'TW', 'HK', 'BG', 'HR', 'UA', 'IN']) {
      expect(Formats.currencies, contains(suggestedCurrency([Locale('en', country)])));
    }
  });
}
