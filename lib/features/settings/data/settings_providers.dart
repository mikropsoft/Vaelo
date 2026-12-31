import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/base_providers.dart';
import '../domain/app_settings.dart';
import 'drift_settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => DriftSettingsRepository(ref.watch(databaseProvider)),
);

final settingsStreamProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(settingsRepositoryProvider).watch(),
);
final settingsProvider = Provider<AppSettings>(
  (ref) => ref.watch(settingsStreamProvider).value ?? AppSettings(),
);

/// Texts and formats in the chosen language, also outside the widget tree.
final formatsProvider = Provider<Formats>((ref) {
  final (localeCode, currency, firstWeekday) = ref.watch(
    settingsProvider.select((s) => (s.localeCode, s.currency, s.firstWeekday)),
  );
  final device = WidgetsBinding.instance.platformDispatcher.locales;
  return Formats(
    l10n: lookupAppLocalizations(resolveLocale(localeCode, device)),
    currency: currency,
    use24Hour: ref.watch(use24HourProvider),
    firstWeekday: firstWeekday,
  );
});

/// Applies a change on top of the stored settings. Changes run one after
/// another, so two quick ones cannot undo each other.
final updateSettingsProvider =
    Provider<Future<void> Function(AppSettings Function(AppSettings current))>((ref) {
      final repository = ref.watch(settingsRepositoryProvider);
      var queue = Future<void>.value();
      return (change) {
        final saved = queue.then((_) async => repository.save(change(await repository.load())));
        queue = saved.then((_) {}, onError: (_) {});
        return saved;
      };
    });
