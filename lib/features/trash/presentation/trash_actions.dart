import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/failures.dart';
import '../../../core/domain/trash.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/utils/error_log.dart';
import '../../../core/widgets/overlays.dart';

/// Asks, deletes, and offers to take it back. [delete] returns the place in
/// the trash. Returns whether something was deleted.
Future<bool> deleteToTrash(
  BuildContext context,
  WidgetRef ref, {
  required String title,
  String? message,
  required Future<int?> Function() delete,
}) => deleteAllToTrash(
  context,
  ref,
  title: title,
  message: message,
  delete: () async => [?await delete()],
);

Future<bool> deleteAllToTrash(
  BuildContext context,
  WidgetRef ref, {
  required String title,
  String? message,
  required Future<List<int>> Function() delete,
}) async {
  final l10n = context.l10n;
  final ok = await confirmAction(
    context,
    title: title,
    message: [?message, l10n.trashNote(TrashItem.keepDays)].join('\n\n'),
    confirmLabel: l10n.commonDelete,
  );
  if (!ok) return false;
  final places = await delete();
  if (places.isNotEmpty && context.mounted) offerRestore(context, ref, places);
  return true;
}

void offerRestore(BuildContext context, WidgetRef ref, List<int> places) {
  final trash = ref.read(trashRepositoryProvider);
  // The page this was deleted from is often gone by the time of an answer.
  final app = Navigator.of(context, rootNavigator: true).context;
  Toasts.show(
    context,
    context.l10n.trashToast,
    icon: VIcon.trash,
    actionLabel: context.l10n.commonUndo,
    onAction: () async {
      for (final place in places) {
        if (!await _restore(app, trash, place)) return;
      }
    },
  );
}

Future<void> restoreFromTrash(BuildContext context, WidgetRef ref, TrashItem item) async {
  final done = context.l10n.trashRestored;
  final back = await _restore(context, ref.read(trashRepositoryProvider), item.id);
  if (back && context.mounted) Toasts.show(context, done, icon: VIcon.repeat);
}

/// Says why if something cannot come back.
Future<bool> _restore(BuildContext context, TrashRepository trash, int place) async {
  final l10n = context.l10n;
  try {
    await trash.restore(place);
    return true;
  } on Object catch (error, stack) {
    if (error is! RestoreConflict) {
      errorLog.add(error, stack, during: 'restoring from the trash');
    }
    if (context.mounted) {
      Toasts.show(context, switch (error) {
        RestoreConflict(kind: TrashKind.journal) => l10n.trashDayTaken,
        RestoreConflict(kind: TrashKind.eventDate) => l10n.trashEventGone,
        _ => l10n.errorTitle,
      }, icon: VIcon.alert);
    }
    return false;
  }
}
