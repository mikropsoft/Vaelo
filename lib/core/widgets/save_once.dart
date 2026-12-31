import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../utils/error_log.dart';
import 'overlays.dart';

/// For forms with a button that saves: a second tap while saving does nothing,
/// and a save that fails says so and can be tried again.
mixin SaveOnce<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  bool _busy = false;

  Future<void> saveOnce(Future<void> Function() save) async {
    if (_busy) return;
    _busy = true;
    try {
      await save();
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'saving a form');
      _busy = false;
      if (mounted) Toasts.show(context, context.l10n.saveFailed, icon: VIcon.alert);
    }
  }
}
