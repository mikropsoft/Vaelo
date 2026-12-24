import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../core/database/backup_service.dart';
import '../core/database/open_database.dart';
import '../core/domain/failures.dart';
import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/providers/providers.dart';
import '../core/widgets/buttons.dart';
import '../core/widgets/overlays.dart';
import '../features/settings/presentation/backup_flow.dart';
import 'boot_screens.dart';

/// Replaces a database that cannot be opened by a new one with the content of
/// a backup, or by an empty one.
final replaceVaultProvider = Provider<Future<void> Function(String? backup)>((ref) {
  final clock = ref.watch(clockProvider);
  return (backup) async {
    if (backup != null) {
      // Everything that could be wrong with it shows up here, while the old
      // file is still there.
      await _fill(AppDatabase(openInMemory()), clock, backup);
    }
    await deleteVault();
    if (backup != null) await _fill(AppDatabase(openVault()), clock, backup);
    ref.invalidate(databaseProvider);
  };
});

Future<void> _fill(AppDatabase db, DateTime Function() clock, String backup) async {
  try {
    await BackupService(db, clock).restore(backup);
  } finally {
    await db.close();
  }
}

/// Shown while the database cannot be opened. The app and its navigation do not
/// exist yet, so this brings its own for the sheets.
class VaultRescue extends StatelessWidget {
  const VaultRescue({super.key});

  @override
  Widget build(BuildContext context) => Navigator(
    onGenerateRoute: (settings) => PageRouteBuilder<void>(
      settings: settings,
      pageBuilder: (_, _, _) => const _RescuePage(),
    ),
  );
}

class _RescuePage extends ConsumerStatefulWidget {
  const _RescuePage();

  @override
  ConsumerState<_RescuePage> createState() => _RescuePageState();
}

class _RescuePageState extends ConsumerState<_RescuePage> {
  bool _busy = false;

  Future<void> _guard(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l10n = context.l10n;
    String? problem;
    try {
      await action();
    } on BackupFailure catch (failure) {
      problem = backupProblemText(l10n, failure.problem);
    } on Object {
      problem = l10n.errorMessage;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (problem != null) Toasts.show(context, problem, icon: VIcon.alert);
  }

  Future<bool> _agree(String title, String message) async {
    final l10n = context.l10n;
    return await confirmAction(
          context,
          title: title,
          message: message,
          confirmLabel: title,
          icon: VIcon.alert,
        ) &&
        mounted &&
        await confirmAction(
          context,
          title: l10n.dataResetAgainTitle,
          message: l10n.dataResetAgainMessage,
          confirmLabel: title,
          icon: VIcon.alert,
        );
  }

  Future<void> _restore() => _guard(() async {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final replace = ref.read(replaceVaultProvider);
    final backup = await openBackup(context, ref);
    if (backup == null || !mounted) return;
    final agreed = await _agree(
      l10n.dataRestore,
      l10n.vaultRestoreMessage(
        fmt.date(backup.summary.day),
        l10n.dataRows(backup.summary.rows),
      ),
    );
    if (agreed) await replace(backup.json);
  });

  Future<void> _startOver() => _guard(() async {
    final l10n = context.l10n;
    final replace = ref.read(replaceVaultProvider);
    if (await _agree(l10n.dataReset, l10n.vaultResetMessage)) await replace(null);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return NoticeScreen(
      icon: VIcon.lock,
      title: l10n.vaultTitle,
      message: l10n.vaultMessage,
      actions: [
        VButton(
          label: l10n.vaultRetry,
          icon: VIcon.repeat,
          expand: true,
          onTap: _busy ? null : () => ref.invalidate(databaseProvider),
        ),
        VButton(
          label: l10n.dataRestore,
          icon: VIcon.download,
          kind: ButtonKind.glass,
          expand: true,
          onTap: _busy ? null : _restore,
        ),
        VButton(
          label: l10n.dataReset,
          kind: ButtonKind.quiet,
          expand: true,
          onTap: _busy ? null : _startOver,
        ),
      ],
    );
  }
}
