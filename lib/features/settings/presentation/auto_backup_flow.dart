import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../data/auto_backup.dart';
import 'password_sheet.dart';

enum _Choice { now, change, stop }

/// Turns the automatic backup on, or offers what can be done with it.
Future<void> manageAutoBackup(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.dataErrorSave, () async {
      final l10n = context.l10n;
      final backup = ref.read(autoBackupProvider.notifier);
      final state = await ref.read(autoBackupProvider.future);
      if (!context.mounted) return;
      if (state == null || state.lost) return _choose(context, ref);
      final choice = await pickOption<_Choice>(
        context,
        title: l10n.autoBackup,
        options: [
          PickOption(_Choice.now, l10n.autoBackupNow, icon: VIcon.upload),
          PickOption(_Choice.change, l10n.autoBackupChange, icon: VIcon.pen),
          PickOption(_Choice.stop, l10n.autoBackupStop, icon: VIcon.close),
        ],
      );
      if (!context.mounted) return;
      switch (choice?.value) {
        case null:
          return;
        case _Choice.now:
          final result = await backup.run(force: true);
          if (!context.mounted) return;
          final failed = result == AutoBackupResult.failed;
          Toasts.show(
            context,
            failed ? l10n.autoBackupToast : l10n.dataBackupSaved,
            icon: failed ? VIcon.alert : VIcon.shield,
          );
        case _Choice.change:
          await _choose(context, ref);
        case _Choice.stop:
          if (await ownerAgrees(ref)) await backup.turnOff();
      }
    });

Future<void> _choose(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final backup = ref.read(autoBackupProvider.notifier);
  final folders = ref.read(folderStoreProvider);
  if (!await ownerAgrees(ref) || !context.mounted) return;
  final password = await choosePassword(context, title: l10n.autoBackup);
  if (password == null) return;
  final folder = await folders.pick();
  if (folder == null) return;
  final works = await backup.turnOn(folder, password);
  if (!context.mounted) return;
  Toasts.show(
    context,
    works ? l10n.autoBackupStarted : l10n.autoBackupFolderError,
    icon: works ? VIcon.shield : VIcon.alert,
  );
}
