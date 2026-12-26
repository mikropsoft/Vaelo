import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../core/database/aside_vaults.dart';
import '../core/database/backup_service.dart';
import '../core/database/open_database.dart';
import '../core/database/vault_trouble.dart';
import '../core/domain/failures.dart';
import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/providers/providers.dart';
import '../core/widgets/buttons.dart';
import '../core/widgets/overlays.dart';
import '../features/settings/data/auto_backup.dart';
import '../features/settings/presentation/backup_flow.dart';
import 'boot_screens.dart';

typedef ReplaceVault = Future<void> Function(
  String? backup, {
  required bool keepOld,
  bool newRoom,
});

/// Replaces a database that cannot be opened by a new one with the content of
/// a backup, or by an empty one. The old one is put aside, unless there is no
/// way that it could ever be opened again.
final replaceVaultProvider = Provider<ReplaceVault>((ref) {
  final clock = ref.watch(clockProvider);
  final folder = ref.watch(appFolderProvider);
  return (backup, {required keepOld, newRoom = false}) async {
    if (backup != null) {
      // Everything that could be wrong with it shows up here, while the old
      // file is still there.
      await _fill(AppDatabase(openInMemory()), clock, backup);
    }
    await ref.read(databaseProvider).close();
    if (keepOld) {
      await ref.read(asideVaultsProvider).add(newRoom: newRoom);
    } else {
      await deleteVault(await folder());
    }
    if (backup != null) {
      await _fill(AppDatabase(openVault(folder)), clock, backup);
    } else {
      // An empty app would soon push the good copies out of the folder.
      await ref.read(autoBackupProvider.notifier).turnOff();
    }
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
  late final VaultTrouble _trouble = VaultTrouble.of(ref.read(settingsStreamProvider).error);

  /// Without its key nobody can open the old data any more.
  bool get _keepOld => _trouble != VaultTrouble.keyGone;
  bool get _newRoom => _trouble == VaultTrouble.keyLocked;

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
    final agreed = await confirmAction(
      context,
      title: title,
      message: message,
      confirmLabel: title,
      icon: VIcon.alert,
    );
    if (!agreed || !mounted) return false;
    return _keepOld ||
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
    final date = fmt.date(backup.summary.day);
    final rows = l10n.dataRows(backup.summary.rows);
    final agreed = await _agree(
      l10n.dataRestore,
      _keepOld
          ? l10n.vaultRestoreAside(AsideVaults.keepDays, date, rows)
          : l10n.vaultRestoreMessage(date, rows),
    );
    if (agreed) await replace(backup.json, keepOld: _keepOld, newRoom: _newRoom);
  });

  Future<void> _startOver() => _guard(() async {
    final l10n = context.l10n;
    final replace = ref.read(replaceVaultProvider);
    final agreed = await _agree(
      l10n.dataReset,
      _keepOld ? l10n.vaultResetAside(AsideVaults.keepDays) : l10n.vaultResetMessage,
    );
    if (agreed) await replace(null, keepOld: _keepOld, newRoom: _newRoom);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return NoticeScreen(
      icon: VIcon.lock,
      title: l10n.vaultTitle,
      message: switch (_trouble) {
        VaultTrouble.keyGone => l10n.vaultMessageKeyGone,
        VaultTrouble.keyLocked => l10n.vaultMessage,
        VaultTrouble.full => l10n.vaultMessageFull,
        VaultTrouble.upgrade => l10n.vaultMessageUpgrade,
        VaultTrouble.other => l10n.vaultMessageOther,
      },
      actions: [
        VButton(
          label: l10n.vaultRetry,
          icon: VIcon.repeat,
          expand: true,
          onTap: _busy ? null : () => ref.invalidate(databaseProvider),
        ),
        // Everything below needs space as well, and the data itself is fine.
        if (_trouble != VaultTrouble.full) ...[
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
      ],
    );
  }
}
