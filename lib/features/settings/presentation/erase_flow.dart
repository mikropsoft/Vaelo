import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../onboarding/data/sample_store.dart';
import '../data/auto_backup.dart';
import 'backup_flow.dart';

Future<void> deleteSamples(BuildContext context, WidgetRef ref, SampleStore samples) =>
    guarded(context, context.l10n.errorMessage, () async {
      final l10n = context.l10n;
      final ok = await confirmAction(
        context,
        title: l10n.dataSamplesTitle,
        message: l10n.dataSamplesMessage,
        confirmLabel: l10n.commonDelete,
      );
      if (!ok || !context.mounted) return;
      await swapData(ref, samples.remove);
      if (context.mounted) Toasts.show(context, l10n.dataSamplesDone, icon: VIcon.trash);
    });

/// Deletes everything after asking twice.
Future<void> eraseEverything(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.errorMessage, () async {
      final l10n = context.l10n;
      if (!await ownerAgrees(ref) || !context.mounted) return;
      final first = await confirmAction(
        context,
        title: l10n.dataResetTitle,
        message: l10n.dataResetMessage,
        confirmLabel: l10n.dataResetConfirm,
      );
      if (!first || !context.mounted) return;
      final second = await confirmAction(
        context,
        title: l10n.dataResetAgainTitle,
        message: l10n.dataResetAgainMessage,
        confirmLabel: l10n.dataResetConfirm,
        icon: VIcon.alert,
      );
      if (!second || !context.mounted) return;
      final service = ref.read(backupServiceProvider);
      final asides = ref.read(asideVaultsProvider);
      await ref.read(autoBackupProvider.notifier).turnOff();
      for (final since in await asides.all()) {
        await asides.delete(since);
      }
      if (context.mounted) await swapData(ref, service.eraseAll);
    });
