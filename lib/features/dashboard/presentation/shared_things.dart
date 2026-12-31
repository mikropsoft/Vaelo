import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/photo.dart';
import '../../../core/files/photo_store.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/system_bridge.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../calendar/presentation/calendar_files.dart';
import '../../finance/presentation/statement_sheet.dart';
import '../../notes/domain/note.dart';
import '../../notes/domain/rich_document.dart';
import '../../settings/presentation/backup_flow.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_editor.dart';

/// Splits [text] into a title of at most [most] letters and what is left.
({String title, String rest}) splitTitle(String text, {int most = 120}) {
  final lines = text.split('\n');
  final first = lines.first.trim();
  if (first.characters.length > most) return (title: '', rest: text);
  return (title: first, rest: lines.skip(1).join('\n').trim());
}

/// Finds the right place for what another app hands over.
Future<void> receiveShared(BuildContext context, WidgetRef ref, Shared shared) => guarded(
  context,
  context.l10n.dataErrorRead,
  () => switch (shared) {
    SharedText(:final text) when text.trim().isEmpty => Future.value(),
    SharedText(:final text) => _receiveText(context, ref, text.trim()),
    SharedPhotos(:final photos) => _receivePhotos(context, ref, photos),
    SharedFile(:final content) => _openFile(context, ref, content),
    SharedNothing() => throw const FormatException('Nothing to read'),
  },
);

/// Photos become a new note.
Future<void> _receivePhotos(
  BuildContext context,
  WidgetRef ref,
  List<PickedPhoto> photos,
) async {
  final router = GoRouter.of(context);
  final notes = ref.read(noteRepositoryProvider);
  final id = await notes.save(
    NoteDraft(
      kind: NoteKind.text,
      body: RichDocument(text: '').encode(),
      plainText: '',
    ),
  );
  for (final (:content, :width, :height) in photos) {
    await notes.addPhoto(id, PhotoDraft(content: content, width: width, height: height));
  }
  await router.push('/notes/$id');
}

/// Tells backups, calendars and bank statements apart by what is in them, as
/// their names and types depend on the app they come from.
Future<void> _openFile(BuildContext context, WidgetRef ref, Uint8List content) async {
  final start = latin1.decode(content.take(512).toList()).trimLeft();
  if (SealedBackup.isSealed(content) || start.startsWith('{')) {
    return restoreBackup(context, ref, content);
  }
  if (start.toUpperCase().contains('BEGIN:VCALENDAR')) {
    return openCalendar(context, ref, content);
  }
  if (start.contains('%PDF') || start.startsWith('PK')) {
    return Toasts.show(context, context.l10n.shareUnknown, icon: VIcon.alert);
  }
  await openStatement(context, ref, content);
}

/// Turns text into a task or a note.
Future<void> _receiveText(BuildContext context, WidgetRef ref, String text) async {
  final l10n = context.l10n;
  final router = GoRouter.of(context);
  final notes = ref.read(noteRepositoryProvider);
  final today = ref.read(todayProvider);
  final picked = await pickOption<bool>(
    context,
    title: l10n.shareTitle,
    options: [
      PickOption(true, l10n.dashQuickTask, icon: VIcon.tasks),
      PickOption(false, l10n.dashQuickNote, icon: VIcon.notes),
    ],
  );
  if (picked == null || !context.mounted) return;
  final (:title, :rest) = splitTitle(text);
  if (picked.value!) {
    await showTaskEditor(
      context,
      draft: TaskDraft(title: title, description: rest, dueDay: today),
    );
    return;
  }
  final id = await notes.save(
    NoteDraft(
      kind: NoteKind.text,
      title: title,
      body: RichDocument(text: rest).encode(),
      plainText: rest,
    ),
  );
  await router.push('/notes/$id');
}
