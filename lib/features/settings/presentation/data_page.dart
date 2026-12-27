import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/backup_service.dart';
import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/failures.dart';
import '../../../core/domain/trash.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../achievements/presentation/unlock_watcher.dart';
import '../../calendar/data/zone_clock.dart';
import '../../calendar/domain/ics.dart';
import '../../export/domain/paper.dart';
import '../../export/domain/written_pages.dart';
import '../../export/presentation/save_pages.dart';
import '../../finance/presentation/statement_sheet.dart';
import '../../onboarding/data/sample_store.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../data/auto_backup.dart';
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

final _asidesProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(asideVaultsProvider).all(),
);

enum _AutoChoice { now, change, stop }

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
    if (!await ownerAgrees(ref) || !mounted) return;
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

  Future<void> _autoBackup() => _guard(context.l10n.dataErrorSave, () async {
    final l10n = context.l10n;
    final backup = ref.read(autoBackupProvider.notifier);
    final state = await ref.read(autoBackupProvider.future);
    if (!mounted) return;
    if (state == null || state.lost) return _chooseAutoBackup();
    final choice = await pickOption<_AutoChoice>(
      context,
      title: l10n.autoBackup,
      options: [
        PickOption(_AutoChoice.now, l10n.autoBackupNow, icon: VIcon.upload),
        PickOption(_AutoChoice.change, l10n.autoBackupChange, icon: VIcon.pen),
        PickOption(_AutoChoice.stop, l10n.autoBackupStop, icon: VIcon.close),
      ],
    );
    if (!mounted) return;
    switch (choice?.value) {
      case null:
        return;
      case _AutoChoice.now:
        final result = await backup.run(force: true);
        if (!mounted) return;
        final failed = result == AutoBackupResult.failed;
        Toasts.show(
          context,
          failed ? l10n.autoBackupToast : l10n.dataBackupSaved,
          icon: failed ? VIcon.alert : VIcon.shield,
        );
      case _AutoChoice.change:
        await _chooseAutoBackup();
      case _AutoChoice.stop:
        if (await ownerAgrees(ref)) await backup.turnOff();
    }
  });

  Future<void> _chooseAutoBackup() async {
    final l10n = context.l10n;
    final backup = ref.read(autoBackupProvider.notifier);
    final folders = ref.read(folderStoreProvider);
    if (!await ownerAgrees(ref) || !mounted) return;
    final password = await choosePassword(context, title: l10n.autoBackup);
    if (password == null) return;
    final folder = await folders.pick();
    if (folder == null) return;
    final works = await backup.turnOn(folder, password);
    if (!mounted) return;
    Toasts.show(
      context,
      works ? l10n.autoBackupStarted : l10n.autoBackupFolderError,
      icon: works ? VIcon.shield : VIcon.alert,
    );
  }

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
    if (!ok || !await ownerAgrees(ref)) return;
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
    if (!ok || !await ownerAgrees(ref)) return;
    await _replacing(service.undoRestore);
    if (mounted) Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
  });

  /// Tries once more to open data that was put aside, and brings it back.
  Future<void> _openAside(DateTime since) => _guard(context.l10n.vaultAsideFailed, () async {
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
    final String json;
    try {
      json = await BackupService(old, clock).export();
    } finally {
      await old.close();
    }
    await _replacing(() => service.restore(json));
    await asides.delete(since);
    if (!mounted) return;
    ref.invalidate(_asidesProvider);
    Toasts.show(context, l10n.dataRestored, icon: VIcon.shield);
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
    if (data == null || !await ownerAgrees(ref) || !mounted) return;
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

  Future<void> _exportPages(
    String name,
    List<PaperBlock> Function(WrittenPages pages, DataSnapshot data) blocks,
  ) => _guard(context.l10n.dataErrorSave, () async {
    final data = ref.read(snapshotProvider).value;
    if (data == null) return;
    await savePages(
      context,
      ref,
      name: 'vaelo-$name-${ref.read(todayProvider).iso}',
      blocks: blocks(writtenPages(context, ref), data),
    );
  });

  Future<void> _exportCalendar() => _guard(context.l10n.dataErrorSave, () async {
    final l10n = context.l10n;
    final files = ref.read(fileStoreProvider);
    final events = ref.read(eventsProvider).value ?? const [];
    if (events.isEmpty) return Toasts.show(context, l10n.exportNothing, icon: VIcon.info);
    final file = writeIcs(
      events,
      now: ref.read(clockProvider)(),
      allDayMinutes: ref.read(settingsProvider).allDayReminderMinutes,
    );
    final name = 'vaelo-calendar-${ref.read(todayProvider).iso}.ics';
    if (!await ownerAgrees(ref)) return;
    final saved = await files.save(name, utf8.encode(file), mimeType: 'text/calendar');
    if (saved && mounted) Toasts.show(context, l10n.dataExportSaved);
  });

  Future<void> _importCalendar() => _guard(context.l10n.dataErrorRead, () async {
    final l10n = context.l10n;
    final repository = ref.read(eventRepositoryProvider);
    final before = ref.read(eventsProvider).value ?? const [];
    final bytes = await ref.read(fileStoreProvider).open();
    if (bytes == null || !mounted) return;
    final found = readIcs(
      utf8.decode(bytes, allowMalformed: true),
      clock: clockOfZone,
      allDayMinutes: ref.read(settingsProvider).allDayReminderMinutes,
    );
    if (found == null) {
      return Toasts.show(context, l10n.calendarFileError, icon: VIcon.alert);
    }
    final known = {
      for (final e in before) (e.title, e.startDay, e.startMinutes, e.recurrence != null),
    };
    final fresh = [
      for (final event in found)
        if (event.draft case final d
            when known.add((d.title, d.startDay, d.startMinutes, d.recurrence != null)))
          event,
    ];
    if (fresh.isEmpty) {
      return Toasts.show(context, l10n.calendarFileNone, icon: VIcon.info);
    }
    final left = found.length - fresh.length;
    final simplified = fresh.where((event) => event.simplified).length;
    final ok = await confirmAction(
      context,
      title: l10n.calendarFileTitle(fresh.length),
      message: [
        l10n.calendarFileMessage,
        if (left > 0) l10n.calendarFileKnown(left),
        if (simplified > 0) l10n.calendarFileSimplified(simplified),
      ].join('\n\n'),
      confirmLabel: l10n.commonAdd,
      icon: VIcon.calendar,
      destructive: false,
    );
    if (!ok) return;
    final ids = await repository.addAll([
      for (final event in fresh) (event.draft, event.skippedDays),
    ]);
    if (!mounted) return;
    Toasts.show(
      context,
      l10n.calendarFileAdded(ids.length),
      icon: VIcon.calendar,
      actionLabel: l10n.commonUndo,
      onAction: () => unawaited(repository.removeAll(ids)),
    );
  });

  Future<void> _reset() async {
    final l10n = context.l10n;
    if (!await ownerAgrees(ref) || !mounted) return;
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
      final service = ref.read(backupServiceProvider);
      final asides = ref.read(asideVaultsProvider);
      await ref.read(autoBackupProvider.notifier).turnOff();
      for (final since in await asides.all()) {
        await asides.delete(since);
      }
      await _replacing(service.eraseAll);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final lastBackup = ref.watch(settingsProvider.select((s) => s.lastBackup));
    final safetyCopy = ref.watch(_safetyCopyProvider).value;
    final auto = ref.watch(autoBackupProvider).value;
    final today = ref.watch(todayProvider);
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
                icon: VIcon.repeat,
                label: l10n.autoBackup,
                detail: switch (auto) {
                  null => l10n.autoBackupOff,
                  AutoBackupState(lost: true) => l10n.autoBackupLost,
                  AutoBackupState(failedDay: _?) => l10n.autoBackupFailed,
                  AutoBackupState(:final name) => l10n.autoBackupOn(name),
                },
                value: auto == null
                    ? l10n.settingsNotificationsOff
                    : l10n.settingsNotificationsOn,
                onTap: _busy ? null : _autoBackup,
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
                    fmt.relative(Day.of(safetyCopy.toLocal()), today),
                  ),
                  onTap: _busy ? null : _undoRestore,
                ),
              for (final since in ref.watch(_asidesProvider).value ?? const <DateTime>[])
                FormRow(
                  icon: VIcon.archive,
                  label: l10n.vaultAside,
                  detail: l10n.vaultAsideDetail(fmt.relative(Day.of(since), today)),
                  onTap: _busy ? null : () => _openAside(since),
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
            title: '${l10n.dataExport}  ·  ${l10n.dataExportPages}',
            children: [
              FormRow(
                icon: VIcon.notes,
                label: l10n.moduleNotes,
                detail:
                    (ref.watch(notesProvider).value ?? const []).any(
                      (item) => item.photos.isNotEmpty,
                    )
                    ? l10n.dataExportNotesPhotos
                    : null,
                onTap: _busy
                    ? null
                    : () => _exportPages('notes', (pages, data) => pages.notes(data.notes)),
              ),
              FormRow(
                icon: VIcon.journal,
                label: l10n.moduleJournal,
                onTap: _busy
                    ? null
                    : () => _exportPages(
                        'journal',
                        (pages, data) =>
                            pages.journal(data.journal.sortedBy((item) => item.entry.day)),
                      ),
              ),
            ],
          ),
        ),
        PageBox(
          top: 24,
          child: FormGroup(
            title: l10n.moduleFinance,
            children: [
              FormRow(
                icon: VIcon.download,
                label: l10n.statementImport,
                detail: l10n.statementImportDetail,
                onTap: _busy ? null : () => importStatement(context, ref),
              ),
            ],
          ),
        ),
        PageBox(
          top: 24,
          child: FormGroup(
            title: l10n.moduleCalendar,
            children: [
              FormRow(
                icon: VIcon.upload,
                label: l10n.calendarFileExport,
                detail: l10n.calendarFileExportDetail,
                onTap: _busy ? null : _exportCalendar,
              ),
              FormRow(
                icon: VIcon.download,
                label: l10n.calendarFileImport,
                detail: l10n.calendarFileImportDetail,
                onTap: _busy ? null : _importCalendar,
              ),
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
