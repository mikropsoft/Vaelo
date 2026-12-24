import 'dart:async';

import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../l10n/generated/app_localizations.dart';
import '../domain/day.dart';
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
    'USD', 'EUR', 'GBP', 'TRY', 'JPY', 'CNY', 'INR', 'CAD', 'AUD', 'CHF', //
    'SEK', 'NOK', 'DKK', 'PLN', 'CZK', 'HUF', 'RON', 'BRL', 'MXN', 'KRW',
    'SAR', 'AED', 'EGP', 'ZAR', 'NZD', 'SGD', 'UAH', 'RUB', 'AZN', 'IDR',
    'VND', 'TWD', 'HKD',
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

  /// [hundredths] is how amounts are stored, whatever the currency.
  String money(int hundredths, {bool signed = false}) {
    final text = _money.format((hundredths / 100).abs());
    if (hundredths < 0) return _signed('−', text);
    return signed && hundredths > 0 ? _signed('+', text) : text;
  }

  /// In right-to-left text a sign would drift to the far end of the number, so
  /// a mark ties it to the first digit.
  String _signed(String sign, String text) => _rightToLeft
      ? text.replaceFirstMapped(RegExp(r'\d'), (digit) => '\u200E$sign${digit[0]}')
      : '$sign$text';

  /// Without cents, for headlines.
  String wholeMoney(int hundredths) {
    final text = _wholeMoney.format((hundredths / 100).abs());
    return hundredths < 0 ? _signed('−', text) : text;
  }

  /// For chart labels: whole amounts, shortened from one thousand.
  String compactMoney(int hundredths) => hundredths.abs() < 100000
      ? wholeMoney(hundredths)
      : _compactMoney.format(hundredths / 100);

  String number(num value) => _decimal.format(value);

  /// An amount as plain text for an input field, with this language's mark.
  String amountInput(int hundredths) => _plain(
    (hundredths / 100).toStringAsFixed(
      NumberFormat.simpleCurrency(name: currency).decimalDigits ?? 2,
    ),
  );

  /// The same for numbers that are not money.
  String numberInput(double value) =>
      _plain(value == value.roundToDouble() ? value.toStringAsFixed(0) : '$value');

  /// Reads what [numberInput] wrote or someone typed in its place.
  double? readNumber(String raw) =>
      parseDecimal(raw, decimalMark: asciiDigits(_decimal.symbols.DECIMAL_SEP));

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

  String fullDate(Day day) => _title('yMMMMEEEEd', day);
  String weekdayDate(Day day) => _title('MMMEd', day);
  String longDay(Day day) => _title('MMMMEEEEd', day);
  String shortDate(Day day) => _day('MMMd', day);
  String date(Day day) => _day('yMMMd', day);
  String monthYear(Day day) => _title('yMMMM', day);

  /// The month as it stands inside a sentence. Slavic languages and Greek bend
  /// it there. Finnish texts add their own ending to the plain name.
  String month(Day day) {
    final names = DateFormat.MMMM(locale).dateSymbols;
    return (locale == 'fi' ? names.STANDALONEMONTHS : names.MONTHS)[day.month - 1];
  }

  String shortMonth(Day day) => _day('MMM', day);
  String weekday(Day day) => _title('EEEE', day);
  String shortWeekday(Day day) => _day('E', day);
  String weekdayName(int weekday) => shortWeekday(Day(2024, 1, weekday));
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

/// Reads an amount typed with either a dot or a comma as decimal mark.
int? parseAmount(String raw) {
  final value = parseDecimal(raw);
  return value == null || value > 9999999999 ? null : (value * 100).round();
}
