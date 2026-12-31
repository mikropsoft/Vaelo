import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import 'overlays.dart';

/// Shows [uri] in the browser, or says that there is none.
Future<void> openLink(BuildContext context, Uri uri) async {
  final opened = await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  ).catchError((Object _) => false);
  if (!opened && context.mounted) {
    Toasts.show(context, context.l10n.creditsFailed, icon: VIcon.alert);
  }
}
