import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/features/tasks/domain/day_words.dart';
import 'package:vaelo/features/tasks/domain/quick_task.dart';

/// A Wednesday.
final _today = Day(2026, 7, 22);

void main() {
  Formats formats(String code) => Formats(
    l10n: lookupAppLocalizations(parseLocale(code)),
    currency: 'EUR',
    use24Hour: true,
  );
  DayWords wordsOf(String code) {
    final fmt = formats(code);
    return DayWords.parse(
      fmt.l10n.tasksQuickDays,
      months: fmt.monthNames,
      pattern: fmt.numericDatePattern,
    );
  }

  QuickTask read(String code, String line, {String? notDay}) =>
      QuickTask.read(line, words: wordsOf(code), today: _today, notDay: notDay);

  /// The title and how many days from today it is due.
  (String, int?) split(String code, String line) {
    final quick = read(code, line);
    return (quick.title, quick.day?.difference(_today));
  }

  test('days are read wherever they stand, and the rest is the title', () {
    expect(split('en', 'Call Ada tomorrow'), ('Call Ada', 1));
    expect(split('en', 'Tomorrow, call Ada'), ('call Ada', 1));
    expect(split('en', 'Call Ada today about the car'), ('Call Ada about the car', 0));
    expect(split('en', 'Call Ada the day after tomorrow'), ('Call Ada', 2));
    expect(split('en', 'Call Ada on Friday'), ('Call Ada', 2));
    expect(split('en', 'Call Ada wednesday'), (
      'Call Ada',
      7,
    ), reason: 'today has its own word');
    expect(split('en', 'Call Ada'), ('Call Ada', null));

    final quick = read('en', 'Call Ada tomorrow 18:30 #home !!');
    expect((quick.title, quick.day, quick.minutes), ('Call Ada', _today.addDays(1), 1110));
    expect((quick.tags.single, quick.dayText), ('home', 'tomorrow'));
    expect(QuickTask.read('Call Ada tomorrow').day, isNull, reason: 'no language, no words');
  });

  test('the first day counts, and the user may say that it is none', () {
    expect(split('en', 'Move Friday to Monday'), ('Move to Monday', 2));
    final other = read('en', 'Move on Friday to Monday', notDay: 'on Friday');
    expect((other.title, other.day), ('Move on Friday to', _today.addDays(5)));
    expect(read('en', 'Watch Friday', notDay: 'Friday').isPlain, isTrue);
  });

  test('a day that belongs to a name or repeats stays in the title', () {
    for (final (code, line) in [
      ('en', 'Water the plants every Monday'),
      ('en', 'Prepare Sunday school'),
      ('en', 'Shop on Black Friday'),
      ('tr', 'Pazar alışverişi'),
      ('tr', 'Cuma namazına git'),
      ('tr', 'Her salı koş'),
      ('de', 'Am Morgen laufen'),
      ('de', 'Jeden Montag schwimmen'),
      ('es', 'Correr por la mañana'),
      ('es', 'Comida de Viernes Santo'),
      ('ro', 'Abonament 3 luni'),
      ('ro', 'Abonament trei luni'),
      ('nl', 'Goede morgen zeggen'),
      ('id', 'Laporan 2 minggu'),
      ('vi', 'Gọi lần thứ hai'),
      ('el', 'Δοκιμή δεύτερα φορά'),
      ('ru', 'Проверить среда разработки'),
      ('hi', 'आज का अखबार'),
    ]) {
      expect(split(code, line), (line, null), reason: '$code: $line');
    }
    expect(split('en', 'Tomorrow'), ('Tomorrow', null), reason: 'there is nothing else');
  });

  test('days are read in the language of the user', () {
    for (final (code, line, title, days) in [
      ('tr', 'Yarın Ada’yı ara', 'Ada’yı ara', 1),
      ('tr', 'Fatura öde cuma günü', 'Fatura öde', 2),
      ('tr', 'Çay al PAZAR GÜNÜ', 'Çay al', 4),
      ('de', 'Müll übermorgen', 'Müll', 2),
      ('de', 'Zahnarzt am Freitag', 'Zahnarzt', 2),
      ('fr', 'Appeler Ada aujourd’hui', 'Appeler Ada', 0),
      ('es', 'mañana por la mañana correr', 'por la mañana correr', 1),
      ('pt', 'Reunião na sexta-feira', 'Reunião', 2),
      ('pl', 'Dentysta w sobotę', 'Dentysta', 3),
      ('ru', 'Врач в пятницу', 'Врач', 2),
      ('uk', "Лікар у п'ятницю", 'Лікар', 2),
      ('fi', 'Hammaslääkäri perjantaina', 'Hammaslääkäri', 2),
      ('vi', 'Gọi mẹ ngày mai', 'Gọi mẹ', 1),
      ('ja', '明日 電話', '電話', 1),
      ('zh', '周五　买牛奶', '买牛奶', 2),
      ('ko', '내일 전화하기', '전화하기', 1),
      ('ar', 'اتصل بأمي غدًا', 'اتصل بأمي', 1),
      ('hi', 'कल फोन करें', 'फोन करें', 1),
    ]) {
      expect(split(code, line), (title, days), reason: '$code: $line');
    }
  });

  test('dates are read the way the language writes them', () {
    Day? day(String code, String date) {
      final quick = read(code, 'Call $date');
      expect(quick.title, quick.day == null ? 'Call $date' : 'Call', reason: '$code: $date');
      return quick.day;
    }

    final eve = Day(2026, 12, 24);
    for (final (code, date) in [
      ('en', '2026-12-24'), ('en', 'December 24'), ('en', '24 December'), //
      ('en', 'December 24, 2026'),
      ('en', '24th of December'),
      ('en', '12/24/2026'),
      ('tr', '24 Aralık'), ('tr', '24.12.2026'), ('tr', '24 aralık 2026'),
      ('de', '24.12.'),
      ('de', '24. Dezember'),
      ('fr', '24 décembre'),
      ('fr', '24/12/2026'),
      ('es', '24 de diciembre'), ('pl', '24 grudnia'), ('ru', '24 декабря'),
      ('vi', '24 tháng 12'),
      ('ja', '12月24日'),
      ('zh', '2026年12月24日'),
      ('ko', '12월 24일'),
      ('ar', '٢٤ ديسمبر'), ('hu', 'december 24.'),
    ]) {
      expect(day(code, date), eve, reason: '$code: $date');
    }
    expect(day('en', 'July 22'), _today);
    expect(day('en', 'July 21'), Day(2027, 7, 21), reason: 'the next one');
    expect(day('en', 'February 29 2028'), Day(2028, 2, 29));
    for (final other in [
      '24/7',
      '1/2',
      '3.5',
      '12.50',
      '24.12.',
      '2020-01-01',
      'February 30',
      '13/13/2026', //
      '2126-01-01', 'May', '1.2.3',
    ]) {
      expect(day('en', other), isNull, reason: other);
    }
    expect(day('de', '31.2.'), isNull);
  });

  test('every language names the days', () {
    // There the plain name rather means something else: a market, the
    // environment, a week.
    const unread = {('tr', 7), ('ru', 3), ('id', 7)};
    for (final locale in AppLocalizations.supportedLocales) {
      final code = localeCodeOf(locale);
      final fmt = formats(code);
      final groups = fmt.l10n.tasksQuickDays.split('|');
      expect(groups, hasLength(DayWords.groups), reason: code);
      expect(groups.skip(2).map((group) => group.trim()), everyElement(isNotEmpty));
      final phrases = [
        for (final group in groups.skip(2))
          for (final words in group.split(',')) words.trim().toLowerCase(),
      ];
      expect(phrases.toSet(), hasLength(phrases.length), reason: '$code names a day twice');

      expect(split(code, 'X ${fmt.l10n.dayToday}'), ('X', 0), reason: code);
      expect(split(code, 'X ${fmt.l10n.dayTomorrow}'), ('X', 1), reason: code);
      for (var weekday = 1; weekday <= 7; weekday++) {
        final name = fmt.plainWeekday(weekday);
        final day = read(code, 'X $name').day;
        if (unread.contains((code, weekday))) {
          expect(day, isNull, reason: '$code: $name');
        } else {
          expect(day?.weekday, weekday, reason: '$code: $name');
          expect(day!.difference(_today), inInclusiveRange(1, 7));
        }
      }
      for (var month = 1; month <= 12; month++) {
        final date = Day(2027, month, 15);
        final next = month > 7 ? Day(2026, month, 15) : date;
        final line = 'X 15 ${fmt.month(date)}';
        expect(read(code, line).day, next, reason: '$code: $line');
      }
    }
  });
}
