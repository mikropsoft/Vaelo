import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/failures.dart';
import '../../../core/domain/trash.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../achievements/presentation/unlock_watcher.dart';
import '../../onboarding/data/sample_store.dart';
import '../domain/csv_export.dart';
import 'backup_flow.dart';
import 'password_sheet.dart';

final _samplesProvider = Provider((ref) => SampleStore(ref.watch(databaseProvider)));
final _hasSamplesProvider = StreamProvider.autoDispose<bool>(
  (ref) => ref.watch(_samplesProvider).watchAny(),
);
final _safetyCopyProvider = StreamProvider.autoDispose<DateTime?>(
  (ref) => ref.watch(backupServiceProvider).watchSafetyCopy(),
);

class DataPage extends ConsumerStatefulWidget {
  const DataPage({super.key});

  @override
  ConsumerState<DataPage> createState() => _DataPageState();
}

class _DataPageState extends ConsumerState<DataPage> {
  bool _busy = false;

  /// Runs one action at a time and turns failures into readable messages.
  Future<void> _guard(String fallback, Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l10n = context.l10n;
    try {
      await action();
    } on BackupFailure catch (failure) {
      if (!mounted) return;
      Toasts.show(context, backupProblemText(l10n, failure.problem), icon: VIcon.alert);
    } on Object {
      if (mounted) Toasts.show(context, fallback, icon: VIcon.alert);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _backup() => _guard(context.l10n.dataErrorSave, () async {
    final l10n = context.l10n;
    final today = ref.read(todayProvider);
    final update = ref.read(updateSettingsProvider);
    final folder = ref.read(scratchFolderProvider);
    final files = ref.read(fileStoreProvider);
    final service = ref.read(backupServiceProvider);
    final password = await choosePassword(context);
    if (password == null) return;
    final json = await service.export();
    final saved = password.isEmpty
        ? await files.save(
            'vaelo-backup-${today.iso}.json',
            utf8.encode(json),
            mimeType: 'application/json',
          )
        : await files.save(
            'vaelo-backup-${today.iso}.${SealedBackup.extension}',
            await SealedBackup.seal(json, password, await folder()),
            mimeType: 'application/octet-stream',
          );
    if (!saved) return;
    await update((s) => s.copyWith(lastBackup: () => today));
    if (mounted) Toasts.show(context, l10n.dataBackupSaved, icon: VIcon.shield);
  });

  Future<void> _restore() => _guard(context.l10n.dataErrorRead, () async {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final service = ref.read(backupServiceProvider);
    final update = ref.read(updateSettingsProvider);
    final backup = await openBackup(context, ref);
    if (backup == null || !mounted) return;
    final day = backup.summary.day;
    final ok = await confirmAction(
      context,
      title: l10n.dataRestoreTitle,
      message:
          '${l10n.dataRestoreMessage(fmt.date(day), l10n.dataRows(backup.summary.rows))}'
          '\n\n${l10n.dataRestoreUndoNote(TrashItem.keepDays)}',
      confirmLabel: l10n.dataRestoreConfirm,
      icon: VIcon.download,
    );
    if (!ok) return;
    await _replacing(() async {
      await service.restore(backup.json);
      await update((s) => s.copyWith(lastBackup: () => day));
    });
    if (mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
  });

  Future<void> _undoRestore() => _guard(context.l10n.errorMessage, () async {
    final l10n = context.l10n;
    final service = ref.read(backupServiceProvider);
    final ok = await confirmAction(
      context,
      title: l10n.dataUndoRestore,
      message: l10n.dataUndoRestoreMessage,
      confirmLabel: l10n.dataRestoreConfirm,
      icon: VIcon.repeat,
    );
    if (!ok) return;
    await _replacing(service.undoRestore);
    if (mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
  });

  Future<void> _deleteSamples() => _guard(context.l10n.errorMessage, () async {
    final l10n = context.l10n;
    final samples = ref.read(_samplesProvider);
    final ok = await confirmAction(
      context,
      title: l10n.dataSamplesTitle,
      message: l10n.dataSamplesMessage,
      confirmLabel: l10n.commonDelete,
    );
    if (!ok) return;
    await _replacing(samples.remove);
    if (mounted) Toasts.show(context, l10n.dataSamplesDone, icon: VIcon.trash);
  });

  /// Swaps all data. This page may be gone afterwards, as an erased app starts
  /// over with the welcome.
  Future<void> _replacing(Future<void> Function() action) async {
    final unlocks = ref.read(unlockWatcherProvider);
    final reminders = ref.read(reminderSyncProvider);
    await action();
    unlocks.reset();
    reminders.invalidate();
  }

  Future<void> _export(CsvKind kind) => _guard(context.l10n.dataErrorSave, () async {
    final l10n = context.l10n;
    final data = ref.read(snapshotProvider).value;
    if (data == null) return;
    final csv = CsvExport(
      data: data,
      formats: context.fmt,
      categories: ref.read(categoryByIdProvider),
      categoryName: (category) => categoryLabel(l10n, category),
    ).build(kind);
    final saved = await ref
        .read(fileStoreProvider)
        .save(
          'vaelo-${kind.name}-${ref.read(todayProvider).iso}.csv',
          utf8.encode(csv),
          mimeType: 'text/csv',
        );
    if (saved && mounted) Toasts.show(context, l10n.dataExportSaved);
  });

  Future<void> _reset() async {
    final l10n = context.l10n;
    final first = await confirmAction(
      context,
      title: l10n.dataResetTitle,
      message: l10n.dataResetMessage,
      confirmLabel: l10n.dataResetConfirm,
    );
    if (!first || !mounted) return;
    final second = await confirmAction(
      context,
      title: l10n.dataResetAgainTitle,
      message: l10n.dataResetAgainMessage,
      confirmLabel: l10n.dataResetConfirm,
      icon: VIcon.alert,
    );
    if (!second) return;
    await _guard(l10n.errorMessage, () async {
      await _replacing(ref.read(backupServiceProvider).eraseAll);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final lastBackup = ref.watch(settingsProvider.select((s) => s.lastBackup));
    final safetyCopy = ref.watch(_safetyCopyProvider).value;
    return VPage(
      title: l10n.dataTitle,
      slivers: [
        PageBox(
          top: 4,
          child: FormGroup(
            title: l10n.dataBackup,
            children: [
              FormRow(
                icon: VIcon.upload,
                label: l10n.dataBackupCreate,
                detail: lastBackup == null
                    ? l10n.dataBackupNone
                    : l10n.dataBackupLast(fmt.date(lastBackup)),
                onTap: _busy ? null : _backup,
              ),
              FormRow(
                icon: VIcon.download,
                label: l10n.dataRestore,
                detail: l10n.dataRestoreDetail,
                onTap: _busy ? null : _restore,
              ),
              if (safetyCopy != null)
                FormRow(
                  icon: VIcon.repeat,
                  label: l10n.dataUndoRestore,
                  detail: l10n.dataUndoRestoreDetail(
                    fmt.relative(Day.of(safetyCopy.toLocal()), ref.watch(todayProvider)),
                  ),
                  onTap: _busy ? null : _undoRestore,
                ),
            ],
          ),
        ),
        PageBox(
          top: 18,
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.trash,
                label: l10n.trashTitle,
                value: switch (ref.watch(trashProvider).value?.length ?? 0) {
                  0 => null,
                  final count => fmt.number(count),
                },
                onTap: () => context.push('/settings/trash'),
              ),
              if (ref.watch(_hasSamplesProvider).value ?? false)
                FormRow(
                  icon: VIcon.eyeOff,
                  label: l10n.dataSamples,
                  detail: l10n.dataSamplesDetail,
                  onTap: _busy ? null : _deleteSamples,
                ),
            ],
          ),
        ),
        PageBox(
          top: 24,
          child: FormGroup(
            title: '${l10n.dataExport}  ·  ${l10n.dataExportDetail}',
            children: [
              for (final (kind, icon, label) in [
                (CsvKind.tasks, VIcon.tasks, l10n.dataExportTasks),
                (CsvKind.habits, VIcon.habits, l10n.dataExportHabits),
                (CsvKind.money, VIcon.wallet, l10n.dataExportMoney),
                (CsvKind.focus, VIcon.focus, l10n.dataExportFocus),
              ])
                FormRow(icon: icon, label: label, onTap: _busy ? null : () => _export(kind)),
            ],
          ),
        ),
        PageBox(
          top: 24,
          child: FormGroup(
            title: l10n.dataReset,
            children: [
              FormRow(
                icon: VIcon.trash,
                label: l10n.dataResetAction,
                detail: l10n.dataResetDetail,
                danger: true,
                onTap: _busy ? null : _reset,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
