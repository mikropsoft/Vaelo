import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../journal/presentation/journal_labels.dart';
import '../../journal/presentation/mood_face.dart';
import '../data/paper_printer.dart';
import '../domain/paper.dart';
import '../domain/written_pages.dart';

enum _PageFormat { pdf, text }

WrittenPages writtenPages(BuildContext context, WidgetRef ref) {
  final l10n = context.l10n;
  final categories = ref.read(categoryByIdProvider);
  return WrittenPages(
    formats: context.fmt,
    moodName: (mood) => moodLabel(l10n, mood),
    question: (prompt) => promptLabel(l10n, prompt),
    categoryName: (id) => switch (categories[id]) {
      null => null,
      final category => categoryLabel(l10n, category),
    },
  );
}

/// Asks for the kind of file and saves [blocks] where the user wants them.
/// [name] is the name of the file without its ending.
Future<void> savePages(
  BuildContext context,
  WidgetRef ref, {
  required String name,
  required List<PaperBlock> blocks,
}) async {
  final l10n = context.l10n;
  if (blocks.isEmpty) return Toasts.show(context, l10n.exportNothing, icon: VIcon.info);
  final files = ref.read(fileStoreProvider);
  final printer = ref.read(paperPrinterProvider);
  final notes = ref.read(noteRepositoryProvider);
  final rightToLeft = Directionality.of(context) == TextDirection.rtl;
  if (!await ownerAgrees(ref) || !context.mounted) return;
  final format = await pickOption<_PageFormat>(
    context,
    title: l10n.exportFormat,
    options: [
      PickOption(
        _PageFormat.pdf,
        l10n.exportPdf,
        detail: l10n.exportPdfDetail,
        icon: VIcon.book,
      ),
      PickOption(
        _PageFormat.text,
        l10n.exportText,
        detail: l10n.exportTextDetail,
        icon: VIcon.notes,
      ),
    ],
  );
  Future<Map<int, Uint8List>> photosOf(List<PaperBlock> blocks) async => {
    for (final id in blocks.map((block) => block.photoId).nonNulls) id: ?await notes.photo(id),
  };
  final saved = switch (format?.value) {
    null => false,
    _PageFormat.pdf => await files.save(
      '$name.pdf',
      await printer.pdf(blocks, rightToLeft: rightToLeft, photos: await photosOf(blocks)),
      mimeType: 'application/pdf',
    ),
    _PageFormat.text => await files.save(
      '$name.txt',
      utf8.encode(paperText(blocks)),
      mimeType: 'text/plain',
    ),
  };
  if (saved && context.mounted) Toasts.show(context, l10n.dataExportSaved);
}
