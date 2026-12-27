import 'package:flutter/widgets.dart';

import '../../features/achievements/domain/achievement.dart' show Aura;
import '../domain/hue.dart';

/// The accent and the light in the background.
@immutable
class AuraColors {
  const AuraColors({
    required this.start,
    required this.end,
    required this.accentInk,
    required this.glowA,
    required this.glowB,
    required this.glowC,
  });

  final Color start;
  final Color end;

  /// The accent as readable text on the base color.
  final Color accentInk;
  final Color glowA;
  final Color glowB;
  final Color glowC;

  static AuraColors of(Aura aura, Brightness brightness) =>
      (brightness == Brightness.dark ? _dark : _light)[aura]!;

  static AuraColors lerp(AuraColors a, AuraColors b, double t) => AuraColors(
    start: Color.lerp(a.start, b.start, t)!,
    end: Color.lerp(a.end, b.end, t)!,
    accentInk: Color.lerp(a.accentInk, b.accentInk, t)!,
    glowA: Color.lerp(a.glowA, b.glowA, t)!,
    glowB: Color.lerp(a.glowB, b.glowB, t)!,
    glowC: Color.lerp(a.glowC, b.glowC, t)!,
  );
}

const _dark = {
  Aura.dawn: AuraColors(
    start: Color(0xFFFFB98A),
    end: Color(0xFFFF7A59),
    accentInk: Color(0xFFFFA981),
    glowA: Color(0xFF8A3B26),
    glowB: Color(0xFF14505A),
    glowC: Color(0xFF4A2A4E),
  ),
  Aura.tide: AuraColors(
    start: Color(0xFF9BE8DA),
    end: Color(0xFF35B5A4),
    accentInk: Color(0xFF7FDDCD),
    glowA: Color(0xFF0E5C58),
    glowB: Color(0xFF1C3F66),
    glowC: Color(0xFF3E5A34),
  ),
  Aura.polar: AuraColors(
    start: Color(0xFFB6DBFF),
    end: Color(0xFF4E9BEA),
    accentInk: Color(0xFF9CCBFA),
    glowA: Color(0xFF1B4C80),
    glowB: Color(0xFF17605F),
    glowC: Color(0xFF3A3F6B),
  ),
  Aura.rosewood: AuraColors(
    start: Color(0xFFFFB9C9),
    end: Color(0xFFE8618A),
    accentInk: Color(0xFFFFA3B9),
    glowA: Color(0xFF7A2745),
    glowB: Color(0xFF6B3A25),
    glowC: Color(0xFF2B3E63),
  ),
  Aura.meadow: AuraColors(
    start: Color(0xFFD5EDA0),
    end: Color(0xFF86BD4B),
    accentInk: Color(0xFFBFE07F),
    glowA: Color(0xFF3C5F22),
    glowB: Color(0xFF14565A),
    glowC: Color(0xFF5E5322),
  ),
  Aura.twilight: AuraColors(
    start: Color(0xFFCDBEFF),
    end: Color(0xFF8D73EC),
    accentInk: Color(0xFFBEADFF),
    glowA: Color(0xFF45338A),
    glowB: Color(0xFF6E2F55),
    glowC: Color(0xFF1A4C6A),
  ),
  Aura.solar: AuraColors(
    start: Color(0xFFFFE48C),
    end: Color(0xFFF2AC2B),
    accentInk: Color(0xFFFFD766),
    glowA: Color(0xFF7A541A),
    glowB: Color(0xFF7A3322),
    glowC: Color(0xFF1D4F55),
  ),
};

const _light = {
  Aura.dawn: AuraColors(
    start: Color(0xFFFF9D6B),
    end: Color(0xFFF26644),
    accentInk: Color(0xFFB5411F),
    glowA: Color(0xFFFFC7A3),
    glowB: Color(0xFFBFE3E0),
    glowC: Color(0xFFF6CFD9),
  ),
  Aura.tide: AuraColors(
    start: Color(0xFF55CDBC),
    end: Color(0xFF159485),
    accentInk: Color(0xFF0B6F64),
    glowA: Color(0xFFB2E8DE),
    glowB: Color(0xFFC3DDF5),
    glowC: Color(0xFFE0EBC0),
  ),
  Aura.polar: AuraColors(
    start: Color(0xFF7CB9F5),
    end: Color(0xFF2F7FD6),
    accentInk: Color(0xFF1F62AC),
    glowA: Color(0xFFBCDCFB),
    glowB: Color(0xFFC2EAE3),
    glowC: Color(0xFFDAD8F6),
  ),
  Aura.rosewood: AuraColors(
    start: Color(0xFFF78DAB),
    end: Color(0xFFD5457A),
    accentInk: Color(0xFFAB2C5B),
    glowA: Color(0xFFFFCBD8),
    glowB: Color(0xFFFFDCC4),
    glowC: Color(0xFFD5DFF5),
  ),
  Aura.meadow: AuraColors(
    start: Color(0xFFA5CF62),
    end: Color(0xFF5D952A),
    accentInk: Color(0xFF466F1E),
    glowA: Color(0xFFD9EDB4),
    glowB: Color(0xFFC0E6E2),
    glowC: Color(0xFFF5E7B0),
  ),
  Aura.twilight: AuraColors(
    start: Color(0xFFAB97F7),
    end: Color(0xFF7253DB),
    accentInk: Color(0xFF5B3EC0),
    glowA: Color(0xFFD8CEFB),
    glowB: Color(0xFFF8CEDF),
    glowC: Color(0xFFC5E1F2),
  ),
  Aura.solar: AuraColors(
    start: Color(0xFFFFC94A),
    end: Color(0xFFE39212),
    accentInk: Color(0xFF8D5900),
    glowA: Color(0xFFFFE5A3),
    glowB: Color(0xFFFFCDB3),
    glowC: Color(0xFFC6E7E2),
  ),
};

/// Item and chart colors. Both sets are checked for color-blind separation and
/// contrast against their surface; keep the order of [Hue] when changing them.
const _hueDark = {
  Hue.dawn: Color(0xFFE8743B),
  Hue.tide: Color(0xFF1F9E93),
  Hue.gold: Color(0xFFC98A12),
  Hue.sky: Color(0xFF3D86D8),
  Hue.rose: Color(0xFFC4527F),
  Hue.leaf: Color(0xFF5E9A3A),
  Hue.iris: Color(0xFF8A6BD1),
  Hue.clay: Color(0xFFB0603F),
};

const _hueLight = {
  Hue.dawn: Color(0xFFD9602B),
  Hue.tide: Color(0xFF008C80),
  Hue.gold: Color(0xFFB47600),
  Hue.sky: Color(0xFF2B74C9),
  Hue.rose: Color(0xFFC93F78),
  Hue.leaf: Color(0xFF4A8A1F),
  Hue.iris: Color(0xFF7455C6),
  Hue.clay: Color(0xFF8F4A2C),
};

@immutable
class VaeloColors {
  const VaeloColors({
    required this.brightness,
    required this.aura,
    required this.base,
    required this.baseEnd,
    required this.glow,
    required this.ink,
    required this.inkSoft,
    required this.inkFaint,
    required this.glass,
    required this.glassStrong,
    required this.edge,
    required this.edgeSoft,
    required this.sheet,
    required this.shadow,
    required this.hairline,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.danger,
  });

  /// With [pureBlack], what is dark is black, without any light behind it.
  factory VaeloColors.resolve(Brightness brightness, Aura aura, {bool pureBlack = false}) {
    final colors = AuraColors.of(aura, brightness);
    return brightness == Brightness.dark
        ? VaeloColors(
            brightness: brightness,
            aura: colors,
            base: pureBlack ? const Color(0xFF000000) : const Color(0xFF0B0F15),
            baseEnd: pureBlack ? const Color(0xFF000000) : const Color(0xFF121821),
            glow: pureBlack ? 0 : 0.62,
            ink: const Color(0xFFF6F3EE),
            inkSoft: const Color(0xFFB9BABD),
            inkFaint: const Color(0xFF8B8F96),
            glass: const Color(0x14FFFFFF),
            glassStrong: const Color(0x24FFFFFF),
            edge: const Color(0x3DFFFFFF),
            edgeSoft: const Color(0x0FFFFFFF),
            sheet: pureBlack ? const Color(0xF20C0E12) : const Color(0xD9161C25),
            shadow: const Color(0x66000000),
            hairline: const Color(0x1AFFFFFF),
            onAccent: const Color(0xFF241008),
            success: const Color(0xFF7CC68D),
            warning: const Color(0xFFF0B954),
            danger: const Color(0xFFFF8A7E),
          )
        : VaeloColors(
            brightness: brightness,
            aura: colors,
            base: const Color(0xFFF8F5F1),
            baseEnd: const Color(0xFFEEE9E3),
            glow: 0.85,
            ink: const Color(0xFF1D1B20),
            inkSoft: const Color(0xFF55525A),
            inkFaint: const Color(0xFF75717A),
            glass: const Color(0x8CFFFFFF),
            glassStrong: const Color(0xC7FFFFFF),
            edge: const Color(0xF2FFFFFF),
            edgeSoft: const Color(0x4DFFFFFF),
            sheet: const Color(0xE6FBF8F5),
            shadow: const Color(0x1F5B4636),
            hairline: const Color(0x161D1B20),
            onAccent: const Color(0xFFFFFFFF),
            success: const Color(0xFF2E7D46),
            warning: const Color(0xFF946000),
            danger: const Color(0xFFB9382C),
          );
  }

  final Brightness brightness;
  final AuraColors aura;
  final Color base;
  final Color baseEnd;

  /// How strong the light in the background is.
  final double glow;
  final Color ink;
  final Color inkSoft;
  final Color inkFaint;
  final Color glass;
  final Color glassStrong;

  /// Lit and shaded side of a panel's rim.
  final Color edge;
  final Color edgeSoft;
  final Color sheet;
  final Color shadow;
  final Color hairline;
  final Color onAccent;
  final Color success;
  final Color warning;
  final Color danger;

  bool get isDark => brightness == Brightness.dark;
  Color get accent => aura.accentInk;

  LinearGradient get accentGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [aura.start, aura.end],
  );

  Color hue(Hue hue) => (isDark ? _hueDark : _hueLight)[hue]!;

  /// The hue as text or icon ink on glass.
  Color hueInk(Hue hue) => isDark
      ? Color.lerp(this.hue(hue), const Color(0xFFFFFFFF), 0.38)!
      : Color.lerp(this.hue(hue), const Color(0xFF000000), 0.16)!;

  static VaeloColors lerp(VaeloColors a, VaeloColors b, double t) {
    if (t == 0) return a;
    if (t == 1) return b;
    Color mix(Color Function(VaeloColors) pick) => Color.lerp(pick(a), pick(b), t)!;
    return VaeloColors(
      brightness: t < 0.5 ? a.brightness : b.brightness,
      aura: AuraColors.lerp(a.aura, b.aura, t),
      base: mix((c) => c.base),
      baseEnd: mix((c) => c.baseEnd),
      glow: a.glow + (b.glow - a.glow) * t,
      ink: mix((c) => c.ink),
      inkSoft: mix((c) => c.inkSoft),
      inkFaint: mix((c) => c.inkFaint),
      glass: mix((c) => c.glass),
      glassStrong: mix((c) => c.glassStrong),
      edge: mix((c) => c.edge),
      edgeSoft: mix((c) => c.edgeSoft),
      sheet: mix((c) => c.sheet),
      shadow: mix((c) => c.shadow),
      hairline: mix((c) => c.hairline),
      onAccent: mix((c) => c.onAccent),
      success: mix((c) => c.success),
      warning: mix((c) => c.warning),
      danger: mix((c) => c.danger),
    );
  }
}
