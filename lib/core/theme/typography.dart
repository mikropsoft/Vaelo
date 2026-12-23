import 'package:flutter/widgets.dart';

import 'colors.dart';

/// How letters behave, for everything Inter was not drawn for.
///
/// Joined and stacked scripts break apart when letters are moved together and
/// need more room above and below the line.
enum Script {
  latin(tracking: 1, leading: 1),
  stackedLatin(tracking: 1, leading: 1.06),
  arabic(tracking: 0, leading: 1.16),
  devanagari(tracking: 0, leading: 1.14),
  eastAsian(tracking: 0, leading: 1.06);

  const Script({required this.tracking, required this.leading});

  factory Script.of(Locale locale) => switch (locale.languageCode) {
    'ar' => arabic,
    'hi' => devanagari,
    'ja' || 'ko' || 'zh' => eastAsian,
    'vi' => stackedLatin,
    _ => latin,
  };

  /// Factor for letter spacing.
  final double tracking;

  /// Factor for line heights.
  final double leading;
}

@immutable
class VaeloText {
  const VaeloText(this._colors, [this._script = Script.latin]);

  final VaeloColors _colors;
  final Script _script;

  static const _tabular = [FontFeature.tabularFigures()];

  /// Fonts for scripts Inter lacks. Android picks its own, so only tests that
  /// draw such scripts set this.
  @visibleForTesting
  static List<String>? fallback;

  /// Letter spacing that is safe for the script of the interface.
  double tracking(double spacing) => spacing * _script.tracking;

  /// A line height that leaves room for the script of the interface.
  double leading(double height) => height * _script.leading;

  TextStyle _display(double size, double spacing) => TextStyle(
    fontFamily: 'InterDisplay',
    fontFamilyFallback: fallback,
    fontSize: size,
    height: leading(1.12),
    letterSpacing: tracking(spacing),
    fontWeight: FontWeight.w600,
    color: _colors.ink,
  );

  TextStyle _body(double size, FontWeight weight, Color color, {double height = 1.42}) =>
      TextStyle(
        fontFamily: 'Inter',
        fontFamilyFallback: fallback,
        fontSize: size,
        height: leading(height),
        letterSpacing: size >= 15 ? tracking(-0.15) : 0,
        fontWeight: weight,
        color: color,
      );

  TextStyle get hero => _display(52, -2.2).copyWith(fontFeatures: _tabular, height: leading(1));
  TextStyle get display => _display(34, -1.2);
  TextStyle get title => _display(26, -0.7);
  TextStyle get heading => _display(19, -0.35);
  TextStyle get figure => _display(24, -0.7).copyWith(fontFeatures: _tabular);

  TextStyle get bodyStrong => _body(15, FontWeight.w600, _colors.ink, height: 1.35);
  TextStyle get body => _body(15, FontWeight.w400, _colors.ink);
  TextStyle get bodySoft => _body(15, FontWeight.w400, _colors.inkSoft);
  TextStyle get label => _body(13.5, FontWeight.w500, _colors.ink, height: 1.3);
  TextStyle get labelSoft => _body(13.5, FontWeight.w500, _colors.inkSoft, height: 1.3);
  TextStyle get caption => _body(12.5, FontWeight.w400, _colors.inkSoft, height: 1.35);
  TextStyle get captionFaint => _body(12.5, FontWeight.w400, _colors.inkFaint, height: 1.35);
  TextStyle get micro => _body(11, FontWeight.w600, _colors.inkFaint, height: 1.25);
}
