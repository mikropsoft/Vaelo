import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/l10n/l10n.dart';
import '../core/providers/providers.dart';
import '../core/theme/theme.dart';
import '../features/achievements/presentation/celebration_layer.dart';
import '../features/settings/domain/app_settings.dart';
import 'app_lock.dart';
import 'app_runtime.dart';
import 'boot_screens.dart';
import 'router.dart';
import 'vault_rescue.dart';

class VaeloApp extends ConsumerWidget {
  const VaeloApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localeCode = ref.watch(settingsProvider.select((s) => s.localeCode));
    return WidgetsApp.router(
      onGenerateTitle: (context) => context.l10n.appName,
      color: const Color(0xFFFF7A59),
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(routerProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      locale: localeCode == null ? null : parseLocale(localeCode),
      localeListResolutionCallback: (device, _) =>
          resolveLocale(localeCode, device ?? const []),
      builder: (context, child) => _Frame(child: child!),
    );
  }
}

/// Theme, formats and the choice between boot, error and the app itself.
class _Frame extends ConsumerWidget {
  const _Frame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stored = ref.watch(settingsStreamProvider);
    final settings = ref.watch(settingsProvider);
    final brightness = switch (settings.theme) {
      ThemeChoice.system => MediaQuery.platformBrightnessOf(context),
      ThemeChoice.light => Brightness.light,
      ThemeChoice.dark => Brightness.dark,
    };
    final Widget body;
    if (stored.hasValue) {
      body = AppRuntime(
        child: AppLock(
          child: CelebrationLayer(
            onViewAll: () => ref.read(routerProvider).push('/achievements'),
            child: child,
          ),
        ),
      );
    } else if (stored.hasError) {
      body = const VaultRescue();
    } else {
      body = const BootScreen();
    }

    final onDark = brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: const Color(0x00000000),
        systemNavigationBarColor: const Color(0x00000000),
        systemNavigationBarContrastEnforced: false,
        statusBarIconBrightness: onDark ? Brightness.light : Brightness.dark,
        systemNavigationBarIconBrightness: onDark ? Brightness.light : Brightness.dark,
      ),
      child: AnimatedVaeloTheme(
        brightness: brightness,
        aura: settings.aura,
        pureBlack: settings.pureBlack,
        script: Script.of(Localizations.localeOf(context)),
        reducedEffects: settings.reducedEffects,
        child: FormatScope(
          formats: ref.watch(formatsProvider),
          child: MediaQuery.withClampedTextScaling(
            minScaleFactor: 0.9,
            maxScaleFactor: 2,
            child: ScrollConfiguration(
              behavior: const _GlassScrollBehavior(),
              child: Builder(
                builder: (context) => DefaultTextStyle(
                  style: context.text.body,
                  child: ColoredBox(color: context.colors.base, child: body),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Soft bounces everywhere, no scroll bars and no glow.
class _GlassScrollBehavior extends ScrollBehavior {
  const _GlassScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) => const BouncingScrollPhysics();

  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails _) =>
      child;

  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails _) => child;
}
