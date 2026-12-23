import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import 'overlays.dart';

/// Asks before leaving a form with changes.
class UnsavedGuard extends StatelessWidget {
  const UnsavedGuard({super.key, required this.dirty, required this.child});

  final bool Function() dirty;
  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) async {
      if (didPop) return;
      final navigator = Navigator.of(context);
      if (!dirty()) {
        navigator.pop();
        return;
      }
      final discard = await confirmAction(
        context,
        title: context.l10n.commonDiscardTitle,
        message: context.l10n.commonDiscardMessage,
        confirmLabel: context.l10n.commonDiscard,
        icon: VIcon.alert,
      );
      if (discard && context.mounted) navigator.pop();
    },
    child: child,
  );
}
