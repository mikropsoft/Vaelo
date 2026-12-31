import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/backup_service.dart';
import '../../../core/database/backup_writer.dart';
import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/backup_part.dart';
import '../../../core/domain/trash.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../achievements/presentation/unlock_watcher.dart';
import '../domain/app_settings.dart';
import 'password_sheet.dart';

/// Swaps all data. The page it began on may be gone afterwards, as an erased
/// app starts over with the welcome.
Future<void> swapData(WidgetRef ref, Future<void> Function() action) async {
  final unlocks = ref.read(unlockWatcherProvider);
  final reminders = ref.read(reminderSyncProvider);
  await action();
  unlocks.reset();
  reminders.invalidate();
}

/// Saves everything into a file, with a password if the user wants one.
Future<void> saveBackup(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.dataErrorSave, () async {
      final l10n = context.l10n;
      final today = ref.read(todayProvider);
      final update = ref.read(updateSettingsProvider);
      final folder = ref.read(scratchFolderProvider);
      final files = ref.read(fileStoreProvider);
      final service = ref.read(backupServiceProvider);
      if (!await ownerAgrees(ref) || !context.mounted) return;
      final password = await choosePassword(context);
      if (password == null) return;
      final name = 'vaelo-backup-${today.iso}';
      final (:bytes, mark: _) = await service.export(packed: password.isNotEmpty);
      final saved = password.isEmpty
          ? await files.save('$name.json', bytes, mimeType: 'application/json')
          : await files.save(
              '$name.${SealedBackup.extension}',
              await SealedBackup.seal(bytes, password, await folder()),
              mimeType: 'application/octet-stream',
            );
      if (!saved) return;
      await update((s) => s.having(Setting.lastBackup, today));
      if (context.mounted) Toasts.show(context, l10n.dataBackupSaved, icon: VIcon.shield);
    });

/// Opens a backup, asking for its password if it has one. The user chooses the
/// file unless there are [bytes] already. Null after backing out.
Future<BackupContent?> openBackup(
  BuildContext context,
  WidgetRef ref, [
  Uint8List? bytes,
]) async {
  final folder = ref.read(scratchFolderProvider);
  final content = bytes ?? await ref.read(fileStoreProvider).open();
  if (content == null || !context.mounted) return null;
  if (!SealedBackup.isSealed(content)) return BackupService.read(content);
  final password = await askPassword(context);
  if (password == null) return null;
  return BackupService.read(await SealedBackup.open(content, password, await folder()));
}

String _partName(AppLocalizations l10n, BackupPart part) => switch (part) {
  BackupPart.tasks => l10n.tasksTitle,
  BackupPart.habits => l10n.habitsTitle,
  BackupPart.goals => l10n.moduleGoals,
  BackupPart.notes => l10n.moduleNotes,
  BackupPart.calendar => l10n.moduleCalendar,
  BackupPart.money => l10n.moduleFinance,
  BackupPart.journal => l10n.moduleJournal,
  BackupPart.focus => l10n.moduleFocus,
  BackupPart.settings => l10n.moduleSettings,
};

VIcon _partIcon(BackupPart part) => switch (part) {
  BackupPart.tasks => VIcon.tasks,
  BackupPart.habits => VIcon.habits,
  BackupPart.goals => VIcon.goals,
  BackupPart.notes => VIcon.notes,
  BackupPart.calendar => VIcon.calendar,
  BackupPart.money => VIcon.wallet,
  BackupPart.journal => VIcon.journal,
  BackupPart.focus => VIcon.focus,
  BackupPart.settings => VIcon.settings,
};

/// Brings back a backup, all of it or only some parts. The user chooses the
/// file unless there are [bytes] already.
Future<void> restoreBackup(BuildContext context, WidgetRef ref, [Uint8List? bytes]) =>
    guarded(context, context.l10n.dataErrorRead, () async {
      final l10n = context.l10n;
      final fmt = context.fmt;
      final service = ref.read(backupServiceProvider);
      final update = ref.read(updateSettingsProvider);
      final backup = await openBackup(context, ref, bytes);
      if (backup == null || !context.mounted) return;
      final all = [
        for (final part in BackupPart.values)
          if (part == BackupPart.settings || backup.count(part) > 0) part,
      ];
      final parts = await pickOptions<BackupPart>(
        context,
        title: l10n.dataRestoreParts,
        selected: all.toSet(),
        most: all.length,
        options: [
          for (final part in all)
            PickOption(
              part,
              _partName(l10n, part),
              icon: _partIcon(part),
              detail: part == BackupPart.settings ? null : l10n.dataRows(backup.count(part)),
            ),
        ],
      );
      if (parts == null || parts.isEmpty || !context.mounted) return;
      final whole = parts.length == all.length;
      final day = fmt.date(backup.day);
      final names = [
        for (final part in all)
          if (parts.contains(part)) _partName(l10n, part),
      ].join(fmt.comma);
      final ok = await confirmAction(
        context,
        title: l10n.dataRestoreTitle,
        message: [
          whole
              ? l10n.dataRestoreMessage(day, l10n.dataRows(backup.rows))
              : l10n.dataRestorePartsMessage(day, names),
          l10n.dataRestoreUndoNote(TrashItem.keepDays),
        ].join('\n\n'),
        confirmLabel: l10n.dataRestoreConfirm,
        icon: VIcon.download,
      );
      if (!ok || !await ownerAgrees(ref)) return;
      await swapData(ref, () async {
        await service.replaceWith(whole ? backup : await service.merge(backup, parts));
        if (whole) await update((s) => s.having(Setting.lastBackup, backup.day));
      });
      if (context.mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
    });

Future<void> undoRestore(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.errorMessage, () async {
      final l10n = context.l10n;
      final service = ref.read(backupServiceProvider);
      final ok = await confirmAction(
        context,
        title: l10n.dataUndoRestore,
        message: l10n.dataUndoRestoreMessage,
        confirmLabel: l10n.dataRestoreConfirm,
        icon: VIcon.repeat,
      );
      if (!ok || !await ownerAgrees(ref)) return;
      await swapData(ref, service.undoRestore);
      if (context.mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
    });

/// Tries once more to open the data that was put aside at [since], and brings
/// it back.
Future<void> bringBackAside(BuildContext context, WidgetRef ref, DateTime since) =>
    guarded(context, context.l10n.vaultAsideFailed, () async {
      final l10n = context.l10n;
      final asides = ref.read(asideVaultsProvider);
      final service = ref.read(backupServiceProvider);
      final clock = ref.read(clockProvider);
      final ok = await confirmAction(
        context,
        title: l10n.vaultAsideTitle,
        message:
            '${l10n.vaultAsideMessage}'
            '\n\n${l10n.dataRestoreUndoNote(TrashItem.keepDays)}',
        confirmLabel: l10n.dataRestoreConfirm,
        icon: VIcon.repeat,
      );
      if (!ok || !await ownerAgrees(ref)) return;
      final old = AppDatabase(asides.open(since));
      final BackupFile file;
      try {
        file = await BackupService(old, clock).export();
      } finally {
        await old.close();
      }
      final backup = await BackupService.read(file.bytes);
      await swapData(ref, () => service.replaceWith(backup));
      await asides.delete(since);
      if (context.mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
    });
