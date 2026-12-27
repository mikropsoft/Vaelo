import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/pickers.dart';
import '../../notes/domain/note.dart';
import '../../notes/domain/rich_document.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_editor.dart';

/// Splits [text] into a title of at most [most] letters and what is left.
({String title, String rest}) splitTitle(String text, {int most = 120}) {
  final lines = text.split('\n');
  final first = lines.first.trim();
  if (first.characters.length > most) return (title: '', rest: text);
  return (title: first, rest: lines.skip(1).join('\n').trim());
}

/// Turns text that another app has shared into a task or a note.
Future<void> receiveSharedText(BuildContext context, WidgetRef ref, String text) async {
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
