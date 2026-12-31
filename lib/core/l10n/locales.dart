import 'dart:ui' show Locale;

import '../../l10n/generated/app_localizations.dart';
import '../utils/typed_text.dart';

/// Reads a stored language such as `de` or `zh_Hant`.
Locale parseLocale(String code) {
  final parts = code.split(RegExp('[-_]'));
  String? script;
  String? country;
  for (final part in parts.skip(1)) {
    part.length == 4 ? script = part : country = part;
  }
  return Locale.fromSubtags(
    languageCode: parts.first,
    scriptCode: script,
    countryCode: country,
  );
}

/// The way a language is stored in the settings.
String localeCodeOf(Locale locale) => locale.toString();

/// Languages Android names differently from Vaelo.
const _aliases = {'nb': 'no', 'nn': 'no'};

/// Regions that write Chinese with traditional characters.
const _traditionalRegions = {'TW', 'HK', 'MO'};

Locale? matchLocale(Locale wanted) {
  final language = _aliases[wanted.languageCode] ?? wanted.languageCode;
  final candidates = AppLocalizations.supportedLocales.where((l) => l.languageCode == language);
  if (candidates.length < 2) return candidates.firstOrNull;
  final traditional =
      wanted.scriptCode == 'Hant' ||
      wanted.scriptCode == null && _traditionalRegions.contains(wanted.countryCode);
  return candidates.firstWhere(
    (l) => (l.scriptCode == 'Hant') == traditional,
    orElse: () => candidates.first,
  );
}

/// The chosen language, else the first supported device language, else English.
Locale resolveLocale(String? code, List<Locale> device) {
  if (code != null) {
    if (matchLocale(parseLocale(code)) case final chosen?) return chosen;
  }
  for (final locale in device) {
    if (matchLocale(locale) case final found?) return found;
  }
  return const Locale('en');
}

/// The name under which `intl` knows the dates and numbers of a language.
String intlLocaleOf(String localeName) => localeName == 'zh_Hant' ? 'zh_TW' : localeName;

/// Every supported language with its own name, ordered by that name.
final List<({String code, String name})> languages = [
  for (final locale in AppLocalizations.supportedLocales)
    (code: localeCodeOf(locale), name: lookupAppLocalizations(locale).settingsLanguageName),
]..sort((a, b) => searchKey(a.name).compareTo(searchKey(b.name)));

/// How a stored language calls itself, or null if Vaelo does not speak it.
String? languageName(String? code) =>
    languages.where((language) => language.code == code).firstOrNull?.name;

/// The currency a new user most likely counts in.
String suggestedCurrency(List<Locale> device) {
  for (final locale in device) {
    if (_currencyOfCountry[locale.countryCode] case final code?) return code;
  }
  return 'USD';
}

/// The day a new user's calendar most likely begins on.
int suggestedFirstWeekday(List<Locale> device) {
  final country = device.map((locale) => locale.countryCode).nonNulls.firstOrNull;
  if (_sundayFirst.contains(country)) return DateTime.sunday;
  return _saturdayFirst.contains(country) ? DateTime.saturday : DateTime.monday;
}

const _sundayFirst = {
  'US',
  'CA',
  'MX',
  'BR',
  'AR',
  'CO',
  'CL',
  'PE',
  'VE',
  'GT',
  'JP',
  'KR',
  'TW', //
  'HK', 'MO', 'IL', 'IN', 'PK', 'BD', 'NP', 'TH', 'PH', 'ID', 'SG', 'KE', 'ZA',
  'SA', 'YE',
};
const _saturdayFirst = {
  'EG',
  'DZ',
  'JO',
  'KW',
  'BH',
  'OM',
  'QA',
  'IQ',
  'SY',
  'SD',
  'LY',
  'IR',
  'AF',
};

const _currencyOfCountry = {
  'US': 'USD',
  'GB': 'GBP',
  'TR': 'TRY',
  'JP': 'JPY',
  'CN': 'CNY',
  'IN': 'INR', //
  'CA': 'CAD', 'AU': 'AUD', 'CH': 'CHF', 'LI': 'CHF', 'SE': 'SEK', 'NO': 'NOK',
  'DK': 'DKK', 'PL': 'PLN', 'CZ': 'CZK', 'HU': 'HUF', 'RO': 'RON', 'BR': 'BRL',
  'MX': 'MXN', 'KR': 'KRW', 'SA': 'SAR', 'AE': 'AED', 'EG': 'EGP', 'ZA': 'ZAR',
  'NZ': 'NZD', 'SG': 'SGD', 'UA': 'UAH', 'AZ': 'AZN', 'RU': 'RUB', 'ID': 'IDR',
  'VN': 'VND', 'TW': 'TWD', 'HK': 'HKD', 'AL': 'ALL', 'AM': 'AMD', 'AR': 'ARS',
  'BA': 'BAM', 'BD': 'BDT', 'BH': 'BHD', 'BO': 'BOB', 'BY': 'BYN', 'CL': 'CLP',
  'CO': 'COP', 'CR': 'CRC', 'DO': 'DOP', 'DZ': 'DZD', 'GE': 'GEL', 'GH': 'GHS',
  'GT': 'GTQ', 'IL': 'ILS', 'IQ': 'IQD', 'IS': 'ISK', 'JO': 'JOD', 'KE': 'KES',
  'KW': 'KWD', 'KZ': 'KZT', 'LB': 'LBP', 'LK': 'LKR', 'LY': 'LYD', 'MA': 'MAD',
  'MD': 'MDL', 'MK': 'MKD', 'MY': 'MYR', 'NG': 'NGN', 'NP': 'NPR', 'OM': 'OMR',
  'PE': 'PEN', 'PH': 'PHP', 'PK': 'PKR', 'PY': 'PYG', 'QA': 'QAR', 'RS': 'RSD',
  'TH': 'THB', 'TN': 'TND', 'UY': 'UYU', 'UZ': 'UZS', 'EC': 'USD', 'SV': 'USD',
  // The euro area.
  'AT': 'EUR', 'BE': 'EUR', 'BG': 'EUR', 'CY': 'EUR', 'DE': 'EUR', 'EE': 'EUR',
  'ES': 'EUR', 'FI': 'EUR', 'FR': 'EUR', 'GR': 'EUR', 'HR': 'EUR', 'IE': 'EUR',
  'IT': 'EUR', 'LT': 'EUR', 'LU': 'EUR', 'LV': 'EUR', 'MT': 'EUR', 'NL': 'EUR',
  'PT': 'EUR', 'SI': 'EUR', 'SK': 'EUR', 'ME': 'EUR', 'XK': 'EUR',
};
