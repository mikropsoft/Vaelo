import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/page.dart';
import '../../calendar/presentation/calendar_files.dart';
import '../../finance/presentation/statement_sheet.dart';
import '../../onboarding/data/sample_store.dart';
import '../data/auto_backup.dart';
import '../domain/csv_export.dart';
import 'auto_backup_flow.dart';
import 'backup_flow.dart';
import 'erase_flow.dart';
import 'export_flow.dart';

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

class DataPage extends ConsumerStatefulWidget {
  const DataPage({super.key});

  @override
  ConsumerState<DataPage> createState() => _DataPageState();
}

class _DataPageState extends ConsumerState<DataPage> {
  bool _busy = false;

  /// Runs one thing at a time.
  Future<void> _run(Future<void> Function(BuildContext context, WidgetRef ref) flow) async {
    if (_busy) return;
    setState(() => _busy = true);
    await flow(context, ref);
    if (mounted) setState(() => _busy = false);
  }

  VoidCallback? _tap(Future<void> Function(BuildContext context, WidgetRef ref) flow) =>
      _busy ? null : () => _run(flow);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final lastBackup = ref.watch(settingsProvider.select((s) => s.lastBackup));
    final safetyCopy = ref.watch(_safetyCopyProvider).value;
    final auto = ref.watch(autoBackupProvider).value;
    final today = ref.watch(todayProvider);
    final hasTransfers = ref.watch(transfersProvider).value?.isNotEmpty ?? false;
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
                onTap: _tap(saveBackup),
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
                onTap: _tap(manageAutoBackup),
              ),
              FormRow(
                icon: VIcon.download,
                label: l10n.dataRestore,
                detail: l10n.dataRestoreDetail,
                onTap: _tap(restoreBackup),
              ),
              if (safetyCopy != null)
                FormRow(
                  icon: VIcon.repeat,
                  label: l10n.dataUndoRestore,
                  detail: l10n.dataUndoRestoreDetail(
                    fmt.relative(Day.of(safetyCopy.toLocal()), today),
                  ),
                  onTap: _tap(undoRestore),
                ),
              for (final since in ref.watch(_asidesProvider).value ?? const <DateTime>[])
                FormRow(
                  icon: VIcon.archive,
                  label: l10n.vaultAside,
                  detail: l10n.vaultAsideDetail(fmt.relative(Day.of(since), today)),
                  onTap: _tap((context, ref) async {
                    await bringBackAside(context, ref, since);
                    if (context.mounted) ref.invalidate(_asidesProvider);
                  }),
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
                  onTap: _tap(
                    (context, ref) => deleteSamples(context, ref, ref.read(_samplesProvider)),
                  ),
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
                (CsvKind.subscriptions, VIcon.repeat, l10n.subsTitle),
                (CsvKind.transfers, VIcon.wallet, l10n.transfersTitle),
                (CsvKind.goals, VIcon.goals, l10n.moduleGoals),
                (CsvKind.journal, VIcon.journal, l10n.moduleJournal),
                (CsvKind.focus, VIcon.focus, l10n.dataExportFocus),
              ])
                if (kind != CsvKind.transfers || hasTransfers)
                  FormRow(
                    icon: icon,
                    label: label,
                    onTap: _tap((context, ref) => exportTable(context, ref, kind)),
                  ),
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
                onTap: _tap(
                  (context, ref) => exportPages(
                    context,
                    ref,
                    'notes',
                    (pages, data) => pages.notes(data.notes),
                  ),
                ),
              ),
              FormRow(
                icon: VIcon.journal,
                label: l10n.moduleJournal,
                onTap: _tap(
                  (context, ref) => exportPages(
                    context,
                    ref,
                    'journal',
                    (pages, data) =>
                        pages.journal(data.journal.sortedBy((item) => item.entry.day)),
                  ),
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
                onTap: _tap(importStatement),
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
                onTap: _tap(exportCalendar),
              ),
              FormRow(
                icon: VIcon.download,
                label: l10n.calendarFileImport,
                detail: l10n.calendarFileImportDetail,
                onTap: _tap(importCalendar),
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
                onTap: _tap(eraseEverything),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
