import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../core/l10n/l10n.dart';
import '../core/utils/error_log.dart';

/// Writes down every error that nobody has caught, here on the phone.
void watchForErrors() {
  unawaited(getApplicationSupportDirectory().then(errorLog.keepIn, onError: (_) {}));
  final show = FlutterError.onError;
  FlutterError.onError = (details) {
    final library = details.library ?? '';
    // What Flutter was doing may name what is on the screen.
    errorLog.add(
      details.exception,
      details.stack,
      during: library.startsWith('vaelo')
          ? [library, ?details.context?.toDescription()].join(' ')
          : library,
    );
    show?.call(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    errorLog.add(error, stack);
    return false;
  };
}

/// Data that could not be read shows a button to try again. The reason belongs
/// into the list.
final class TroubleObserver extends ProviderObserver {
  const TroubleObserver();

  @override
  void providerDidFail(ProviderObserverContext context, Object error, StackTrace stackTrace) =>
      errorLog.add(error, stackTrace, during: 'reading data');
}

/// Takes the place of a part that cannot be drawn. It may be anywhere and of
/// any size, also where neither the theme nor the language is known.
class BrokenPart extends StatelessWidget {
  const BrokenPart({super.key});

  static AppLocalizations _words(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations) ??
      lookupAppLocalizations(resolveLocale(null, PlatformDispatcher.instance.locales));

  @override
  Widget build(BuildContext context) {
    final l10n = _words(context);
    final dark = PlatformDispatcher.instance.platformBrightness == Brightness.dark;
    final style = TextStyle(
      inherit: false,
      fontFamily: 'Inter',
      fontSize: 14,
      height: 1.45,
      color: dark ? const Color(0xFFEDE6F0) : const Color(0xFF3A2E36),
    );
    final words = Text(
      '${l10n.errorTitle}\n${l10n.errorMessage}',
      textAlign: TextAlign.center,
      style: style,
    );
    return Directionality(
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: dark ? const Color(0xFF2A2330) : const Color(0xFFF4ECEA),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final page = Navigator.maybeOf(context);
              final wholePage =
                  constraints.hasBoundedHeight &&
                  constraints.maxHeight > 320 &&
                  (page?.canPop() ?? false);
              if (!wholePage) return words;
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    words,
                    const SizedBox(height: 20),
                    Semantics(
                      button: true,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: page!.pop,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            border: Border.all(color: style.color!),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                            child: Text(
                              l10n.commonBack,
                              style: style.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
