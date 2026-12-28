import 'dart:async';

import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../l10n/generated/app_localizations.dart';
import '../domain/day.dart';
import '../domain/money.dart';
import '../utils/typed_text.dart';
import 'locales.dart';

/// Month and weekday names of every language. Loads once and without waiting.
final Future<void> _symbols = initializeDateFormatting();

/// Turns dates, times, money and numbers into text for one language.
class Formats {
  Formats({
    required this.l10n,
    required this.currency,
    required this.use24Hour,
    this.firstWeekday = DateTime.monday,
  }) : locale = intlLocaleOf(l10n.localeName) {
    unawaited(_symbols);
  }

  final AppLocalizations l10n;

  /// The language as `intl` calls it.
  final String locale;
  final String currency;
  final bool use24Hour;

  /// The day weeks begin on, 1 for Monday.
  final int firstWeekday;

  DayRange week(Day day) => DayRange.week(day, firstWeekday);

  /// 1 to 7 in the order they are shown.
  List<int> get weekdays => [for (var i = 0; i < 7; i++) (firstWeekday - 1 + i) % 7 + 1];

  static const currencies = [
    'AED', 'ALL', 'AMD', 'ARS', 'AUD', 'AZN', 'BAM', 'BDT', 'BHD', 'BOB', //
    'BRL', 'BYN', 'CAD', 'CHF', 'CLP', 'CNY', 'COP', 'CRC', 'CZK', 'DKK',
    'DOP', 'DZD', 'EGP', 'EUR', 'GBP', 'GEL', 'GHS', 'GTQ', 'HKD', 'HUF',
    'IDR', 'ILS', 'INR', 'IQD', 'ISK', 'JOD', 'JPY', 'KES', 'KRW', 'KWD',
    'KZT', 'LBP', 'LKR', 'LYD', 'MAD', 'MDL', 'MKD', 'MXN', 'MYR', 'NGN',
    'NOK', 'NPR', 'NZD', 'OMR', 'PEN', 'PHP', 'PKR', 'PLN', 'PYG', 'QAR',
    'RON', 'RSD', 'RUB', 'SAR', 'SEK', 'SGD', 'THB', 'TND', 'TRY', 'TWD',
    'UAH', 'USD', 'UYU', 'UZS', 'VND', 'ZAR',
  ];

  /// Whether the language is written from right to left.
  late final bool _rightToLeft = Bidi.isRtlLanguage(locale);

  /// Whether times are shown without AM and PM. Many languages never use them.
  late final bool clock24 = use24Hour || !(DateFormat.jm(locale).pattern ?? '').contains('a');

  late final _money = NumberFormat.simpleCurrency(locale: locale, name: currency);
  late final _wholeMoney = NumberFormat.simpleCurrency(
    locale: locale,
    name: currency,
    decimalDigits: 0,
  );
  late final _compactMoney = NumberFormat.compactSimpleCurrency(locale: locale, name: currency);
  late final _decimal = NumberFormat.decimalPattern(locale);
  late final _percent = NumberFormat.percentPattern(locale);

  String get currencySymbol => _money.currencySymbol;

  /// Decimal places of the currency.
  late final int _places = _money.decimalDigits ?? 2;

  /// [amount] counts in parts of [amountUnit].
  String money(int amount, {bool signed = false}) {
    final text = _money.format((amount / amountUnit).abs());
    if (amount < 0) return _signed('−', text);
    return signed && amount > 0 ? _signed('+', text) : text;
  }

  /// In right-to-left text a sign would drift to the far end of the number, so
  /// a mark ties it to the first digit.
  String _signed(String sign, String text) => _rightToLeft
      ? text.replaceFirstMapped(RegExp(r'\d'), (digit) => '\u200E$sign${digit[0]}')
      : '$sign$text';

  /// Without cents, for headlines.
  String wholeMoney(int amount) {
    final text = _wholeMoney.format((amount / amountUnit).abs());
    return amount < 0 ? _signed('−', text) : text;
  }

  /// For chart labels: whole amounts, shortened from one thousand.
  String compactMoney(int amount) => amount.abs() < 1000 * amountUnit
      ? wholeMoney(amount)
      : _compactMoney.format(amount / amountUnit);

  String number(num value) => _decimal.format(value);

  /// An amount as plain text for an input field, with this language's mark.
  String amountInput(int amount) => _plain((amount / amountUnit).toStringAsFixed(_places));

  /// Reads what [amountInput] wrote or someone typed in its place. Three digits
  /// after a mark are decimals only where the currency has as many.
  int? readAmount(String raw) {
    final value = parseDecimal(raw, decimalMark: _places == 3 ? _mark : null);
    if (value == null || value > 9999999999) return null;
    return (double.parse(value.toStringAsFixed(_places)) * amountUnit).round();
  }

  /// An amount as spreadsheets of this language read it.
  String amountCell(int amount) =>
      (amount / amountUnit).toStringAsFixed(_places).replaceFirst('.', _mark);

  /// The same for numbers that are not money.
  String numberInput(double value) =>
      _plain(value == value.roundToDouble() ? value.toStringAsFixed(0) : '$value');

  /// Reads what [numberInput] wrote or someone typed in its place.
  double? readNumber(String raw) => parseDecimal(raw, decimalMark: _mark);

  /// The decimal mark in ASCII, a dot or a comma.
  late final String _mark = asciiDigits(_decimal.symbols.DECIMAL_SEP);

  /// What splits the columns of spreadsheet files where the language is spoken.
  String get columnMark => _mark == ',' ? ';' : ',';

  String _plain(String text) => text.replaceFirst('.', _decimal.symbols.DECIMAL_SEP);
  String percent(double ratio) => _percent.format(ratio);

  /// A gain in percent, with its plus sign.
  String percentGain(double ratio) => _signed('+', percent(ratio));

  /// Between the parts of a list.
  String get comma => switch (locale.split('_').first) {
    'ar' => '، ',
    'ja' || 'zh' => '、',
    _ => ', ',
  };

  /// One formatter per pattern, since building one is slow.
  final _dates = <String, DateFormat>{};

  String _moment(String pattern, DateTime moment) =>
      (_dates[pattern] ??= DateFormat(pattern, locale)).format(moment);

  String _day(String pattern, Day day) => _moment(pattern, day.toDateTime());

  /// Dates that stand alone begin with a capital, also where the language
  /// writes months and weekdays small.
  String _title(String pattern, Day day) =>
      toBeginningOfSentenceCase(_day(pattern, day), locale);

  /// [text] as it begins a line of its own.
  String sentence(String text) => toBeginningOfSentenceCase(text, locale);

  String fullDate(Day day) => _title('yMMMMEEEEd', day);
  String weekdayDate(Day day) => _title('MMMEd', day);
  String longDay(Day day) => _title('MMMMEEEEd', day);
  String shortDate(Day day) => _day('MMMd', day);
  String date(Day day) => _day('yMMMd', day);
  String monthYear(Day day) => _title('yMMMM', day);
  String year(Day day) => _day('y', day);

  /// The month as it stands inside a sentence. Slavic languages and Greek bend
  /// it there. Finnish texts add their own ending to the plain name.
  String month(Day day) {
    final names = DateFormat.MMMM(locale).dateSymbols;
    return (locale == 'fi' ? names.STANDALONEMONTHS : names.MONTHS)[day.month - 1];
  }

  String shortMonth(Day day) => _day('MMM', day);
  String narrowMonth(Day day) => _day('MMMMM', day);
  String weekday(Day day) => _title('EEEE', day);
  String shortWeekday(Day day) => _day('E', day);
  String weekdayName(int weekday) => shortWeekday(Day(2024, 1, weekday));

  /// The whole name on its own, not bent and not made to begin a line.
  String plainWeekday(int weekday) =>
      DateFormat.EEEE(locale).dateSymbols.STANDALONEWEEKDAYS[weekday % 7];

  /// The whole names of the months, also as they stand in a date.
  late final Map<String, int> monthNames = {
    for (final names in [
      DateFormat.MMMM(locale).dateSymbols.MONTHS,
      DateFormat.MMMM(locale).dateSymbols.STANDALONEMONTHS,
    ])
      for (final (index, name) in names.indexed) name: index + 1,
  };

  /// How the language writes a date in numbers, such as d.M.y.
  String get numericDatePattern => DateFormat.yMd(locale).pattern ?? '';

  String narrowWeekday(int weekday) => _day('EEEEE', Day(2024, 1, weekday));

  String range(DayRange range) => range.start == range.end
      ? shortDate(range.start)
      : '${shortDate(range.start)} – ${shortDate(range.end)}';

  /// "Today", "Tomorrow", a weekday nearby, or the date.
  String relative(Day day, Day today) {
    final distance = day.difference(today);
    return switch (distance) {
      0 => l10n.dayToday,
      1 => l10n.dayTomorrow,
      -1 => l10n.dayYesterday,
      > 1 && < 7 => weekday(day),
      _ => day.year == today.year ? weekdayDate(day) : date(day),
    };
  }

  String time(int minutes) {
    final moment = DateTime(2024, 1, 1, minutes ~/ 60, minutes % 60);
    return _moment(use24Hour ? 'Hm' : 'jm', moment);
  }

  /// Only the hour, as the time picker shows it.
  String hour(int hour) =>
      clock24 ? hour.toString().padLeft(2, '0') : _moment('j', DateTime(2024, 1, 1, hour));

  String timeOf(DateTime moment) {
    final local = moment.toLocal();
    return time(local.hour * 60 + local.minute);
  }

  String duration(int minutes) {
    final hours = minutes ~/ 60;
    final rest = minutes % 60;
    if (hours == 0) return l10n.durationMinutes(rest);
    if (rest == 0) return l10n.durationHours(hours);
    return l10n.durationHoursMinutes(hours, rest);
  }

  /// `24:59`, or `1:04:59` from an hour up.
  String countdown(Duration left) {
    final seconds = (left.inMilliseconds / 1000).ceil();
    final m = (seconds ~/ 60) % 60;
    final s = (seconds % 60).toString().padLeft(2, '0');
    final h = seconds ~/ 3600;
    return h > 0
        ? '$h:${m.toString().padLeft(2, '0')}:$s'
        : '${m.toString().padLeft(2, '0')}:$s';
  }

  @override
  bool operator ==(Object other) =>
      other is Formats &&
      other.locale == locale &&
      other.currency == currency &&
      other.use24Hour == use24Hour &&
      other.firstWeekday == firstWeekday;

  @override
  int get hashCode => Object.hash(locale, currency, use24Hour, firstWeekday);
}

/// "USD ($)", or just the code when there is no separate symbol.
String currencyLabel(String code) {
  final symbol = NumberFormat.simpleCurrency(name: code).currencySymbol;
  return symbol == code ? code : '$code ($symbol)';
}
