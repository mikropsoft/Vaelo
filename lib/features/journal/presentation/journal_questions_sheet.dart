import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/sortable_column.dart';
import '../../../core/widgets/text_field.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/journal.dart';

/// The questions the user wants to answer every day.
class JournalQuestionsSheet extends ConsumerStatefulWidget {
  const JournalQuestionsSheet({super.key});

  @override
  ConsumerState<JournalQuestionsSheet> createState() => _JournalQuestionsSheetState();
}

class _JournalQuestionsSheetState extends ConsumerState<JournalQuestionsSheet> {
  /// Order while a drag is being saved, so nothing jumps back.
  List<int>? _order;

  Future<void> _edit([JournalQuestion? question]) =>
      showVSheet<void>(context, builder: (_) => _QuestionSheet(question: question));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.watch(journalRepositoryProvider);
    final all = ref.watch(journalQuestionsProvider).value ?? const <JournalQuestion>[];
    final active = [
      for (final question in all)
        if (!question.isArchived) question,
    ];
    if (_order case final order? when order.length == active.length) {
      active.sort((a, b) => order.indexOf(a.id).compareTo(order.indexOf(b.id)));
    }
    final archived = [
      for (final question in all)
        if (question.isArchived) question,
    ];
    return VSheet(
      title: l10n.journalOwnQuestions,
      footer: VButton(
        label: l10n.journalQuestionNew,
        icon: VIcon.plus,
        expand: true,
        onTap: _edit,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.journalOwnIntro, style: context.text.bodySoft),
          const SizedBox(height: 14),
          SortableColumn(
            items: active,
            onMove: (from, to) {
              active.insert(to, active.removeAt(from));
              setState(() => _order = [for (final question in active) question.id]);
              unawaited(repository.reorderQuestions(_order!));
            },
            itemBuilder: (context, index, handle) => Row(
              children: [
                handle,
                Expanded(
                  child: Pressable(
                    onTap: () => _edit(active[index]),
                    scale: 0.985,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      child: Text(active[index].question, style: context.text.body),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FormGroup(
            children: [
              FormRow(
                icon: VIcon.spark,
                label: l10n.journalVaeloQuestions,
                detail: l10n.journalVaeloQuestionsDetail,
                trailing: VSwitch(
                  value: ref.watch(settingsProvider.select((s) => s.journalPrompts)),
                  label: l10n.journalVaeloQuestions,
                  onChanged: (on) => ref.read(updateSettingsProvider)(
                    (s) => s.having(Setting.journalPrompts, on),
                  ),
                ),
              ),
            ],
          ),
          if (archived.isNotEmpty) ...[
            const SizedBox(height: 18),
            FormGroup(
              title: l10n.journalQuestionsAside,
              children: [
                for (final question in archived)
                  FormRow(
                    icon: VIcon.archive,
                    label: question.question,
                    value: l10n.journalQuestionAgain,
                    onTap: () => repository.reviveQuestion(question.id),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _QuestionSheet extends ConsumerStatefulWidget {
  const _QuestionSheet({this.question});

  final JournalQuestion? question;

  @override
  ConsumerState<_QuestionSheet> createState() => _QuestionSheetState();
}

class _QuestionSheetState extends ConsumerState<_QuestionSheet> with SaveOnce {
  late final _text = TextEditingController(text: widget.question?.question ?? '')
    ..addListener(() => setState(() {}));

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save() => saveOnce(() async {
    final repository = ref.read(journalRepositoryProvider);
    if (widget.question case final question?) {
      await repository.renameQuestion(question.id, _text.text);
    } else {
      await repository.addQuestion(_text.text);
    }
    if (mounted) Navigator.of(context).pop();
  });

  Future<void> _drop() async {
    await ref.read(journalRepositoryProvider).dropQuestion(widget.question!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return VSheet(
      title: widget.question == null ? l10n.journalQuestionNew : l10n.journalQuestionEdit,
      trailing: widget.question == null
          ? null
          : IconOrb(
              icon: VIcon.archive,
              label: l10n.journalQuestionDrop,
              size: 42,
              onTap: _drop,
            ),
      footer: VButton(
        label: l10n.commonSave,
        expand: true,
        onTap: _text.text.trim().isEmpty ? null : _save,
      ),
      child: VTextField(
        controller: _text,
        hint: l10n.journalQuestionHint,
        maxLength: 160,
        maxLines: 3,
        autofocus: widget.question == null,
        textInputAction: TextInputAction.done,
      ),
    );
  }
}
