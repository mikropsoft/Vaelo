import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';

/// The thought of the day, the same all day long.
String sparkFor(AppLocalizations l10n, Day day) {
  final sparks = [
    l10n.spark1,
    l10n.spark2,
    l10n.spark3,
    l10n.spark4,
    l10n.spark5,
    l10n.spark6, //
    l10n.spark7,
    l10n.spark8,
    l10n.spark9,
    l10n.spark10,
    l10n.spark11,
    l10n.spark12,
    l10n.spark13,
    l10n.spark14,
    l10n.spark15,
    l10n.spark16,
    l10n.spark17,
    l10n.spark18,
    l10n.spark19, l10n.spark20, l10n.spark21,
  ];
  return sparks[day.epoch % sparks.length];
}

String greetingFor(AppLocalizations l10n, int hour, String name) {
  final greeting = switch (hour) {
    >= 5 && < 12 => l10n.dashMorning,
    >= 12 && < 18 => l10n.dashAfternoon,
    >= 18 && < 23 => l10n.dashEvening,
    _ => l10n.dashNight,
  };
  return name.isEmpty ? greeting : l10n.dashGreetingName(greeting, name);
}
