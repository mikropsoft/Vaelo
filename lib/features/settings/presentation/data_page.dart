import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/failures.dart';
import '../../../core/files/file_store.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../achievements/presentation/unlock_watcher.dart';
import '../domain/csv_export.dart';

final fileStoreProvider = Provider<FileStore>((ref) => const SystemFileStore());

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
      Toasts.show(context, switch (failure.problem) {
        BackupProblem.notJson || BackupProblem.notVaelo => l10n.dataErrorNotJson,
        BackupProblem.newerVersion => l10n.dataErrorNewer,
        BackupProblem.corrupted => l10n.dataErrorCorrupted,
      }, icon: VIcon.alert);
    } on Object {
      if (mounted) Toasts.show(context, fallback, icon: VIcon.alert);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String get _stamp => ref.read(todayProvider).iso;

  Future<void> _backup() => _guard(context.l10n.dataErrorSave, () async {
    final l10n = context.l10n;
    final json = await ref.read(backupServiceProvider).export();
    final saved = await ref
        .read(fileStoreProvider)
        .save('vaelo-backup-$_stamp.json', json, mimeType: 'application/json');
    if (saved && mounted) Toasts.show(context, l10n.dataBackupSaved, icon: VIcon.shield);
  });

  Future<void> _restore() => _guard(context.l10n.dataErrorRead, () async {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final service = ref.read(backupServiceProvider);
    final raw = await ref.read(fileStoreProvider).open();
    if (raw == null || !mounted) return;
    final summary = service.inspect(raw);
    final ok = await confirmAction(
      context,
      title: l10n.dataRestoreTitle,
      message: l10n.dataRestoreMessage(
        fmt.date(Day.of(summary.createdAt.toLocal())),
        l10n.dataRows(summary.rows),
      ),
      confirmLabel: l10n.dataRestoreConfirm,
      icon: VIcon.download,
    );
    if (!ok) return;
    await _replacing(() => service.restore(raw));
    if (mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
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
        .save('vaelo-${kind.name}-$_stamp.csv', csv, mimeType: 'text/csv');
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
                detail: l10n.dataBackupCreateDetail,
                onTap: _busy ? null : _backup,
              ),
              FormRow(
                icon: VIcon.download,
                label: l10n.dataRestore,
                detail: l10n.dataRestoreDetail,
                onTap: _busy ? null : _restore,
              ),
            ],
          ),
        ),
        PageBox(
          top: 10,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(l10n.dataBackupPlain, style: context.text.captionFaint),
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
