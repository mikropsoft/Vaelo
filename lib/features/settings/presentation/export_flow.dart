import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/data_snapshot.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../export/domain/paper.dart';
import '../../export/domain/written_pages.dart';
import '../../export/presentation/save_pages.dart';
import '../../finance/presentation/subscriptions_page.dart' show cycleLabel;
import '../../journal/presentation/journal_labels.dart';
import '../../journal/presentation/mood_face.dart';
import '../../tasks/presentation/task_labels.dart';
import '../domain/csv_export.dart';

/// Saves a table for spreadsheet apps.
Future<void> exportTable(BuildContext context, WidgetRef ref, CsvKind kind) =>
    guarded(context, context.l10n.dataErrorSave, () async {
      final l10n = context.l10n;
      final fmt = context.fmt;
      final data = ref.read(snapshotProvider).value;
      final files = ref.read(fileStoreProvider);
      final name = 'vaelo-${kind.name}-${ref.read(todayProvider).iso}.csv';
      if (data == null || !await ownerAgrees(ref) || !context.mounted) return;
      final csv = CsvExport(
        data: data,
        formats: fmt,
        categories: ref.read(categoryByIdProvider),
        words: CsvWords(
          category: (category) => categoryLabel(l10n, category),
          repeat: (rule) => recurrenceLabel(fmt, rule),
          cycle: (cycle, interval) => cycleLabel(l10n, cycle, interval),
          mood: (mood) => moodLabel(l10n, mood),
          question: (prompt) => promptLabel(l10n, prompt),
        ),
      ).build(kind);
      final saved = await files.save(name, utf8.encode(csv), mimeType: 'text/csv');
      if (saved && context.mounted) Toasts.show(context, l10n.dataExportSaved);
    });

/// Saves [blocks] of the data as pages to read.
Future<void> exportPages(
  BuildContext context,
  WidgetRef ref,
  String name,
  List<PaperBlock> Function(WrittenPages pages, DataSnapshot data) blocks,
) => guarded(context, context.l10n.dataErrorSave, () async {
  final data = ref.read(snapshotProvider).value;
  if (data == null) return;
  await savePages(
    context,
    ref,
    name: 'vaelo-$name-${ref.read(todayProvider).iso}',
    blocks: blocks(writtenPages(context, ref), data),
  );
});
