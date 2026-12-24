import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/failures.dart';
import '../../../core/domain/trash.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/overlays.dart';

/// Asks, deletes, and offers to take it back. [delete] returns the place in
/// the trash. Returns whether something was deleted.
Future<bool> deleteToTrash(
  BuildContext context,
  WidgetRef ref, {
  required String title,
  String? message,
  required Future<int?> Function() delete,
}) async {
  final l10n = context.l10n;
  final ok = await confirmAction(
    context,
    title: title,
    message: [?message, l10n.trashNote(TrashItem.keepDays)].join('\n\n'),
    confirmLabel: l10n.commonDelete,
  );
  if (!ok) return false;
  final place = await delete();
  if (place != null && context.mounted) offerRestore(context, ref, place);
  return true;
}

void offerRestore(BuildContext context, WidgetRef ref, int place) {
  final trash = ref.read(trashRepositoryProvider);
  Toasts.show(
    context,
    context.l10n.trashToast,
    icon: VIcon.trash,
    actionLabel: context.l10n.commonUndo,
    onAction: () => trash.restore(place),
  );
}

Future<void> restoreFromTrash(BuildContext context, WidgetRef ref, TrashItem item) async {
  final l10n = context.l10n;
  try {
    await ref.read(trashRepositoryProvider).restore(item.id);
    if (context.mounted) Toasts.show(context, l10n.trashRestored, icon: VIcon.repeat);
  } on RestoreConflict {
    if (context.mounted) {
      Toasts.show(
        context,
        item.kind == TrashKind.journal ? l10n.trashDayTaken : l10n.errorTitle,
        icon: VIcon.alert,
      );
    }
  }
}
