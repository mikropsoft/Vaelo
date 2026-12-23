import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';
import 'formats.dart';

export '../../l10n/generated/app_localizations.dart';
export 'formats.dart';
export 'locales.dart';

/// Makes the formats for the current language and currency available below it.
class FormatScope extends InheritedWidget {
  const FormatScope({super.key, required this.formats, required super.child});

  final Formats formats;

  static Formats of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<FormatScope>();
    assert(scope != null, 'No FormatScope above this context');
    return scope!.formats;
  }

  @override
  bool updateShouldNotify(FormatScope oldWidget) => oldWidget.formats != formats;
}

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  Formats get fmt => FormatScope.of(this);
}
