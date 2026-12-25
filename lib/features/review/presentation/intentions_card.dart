import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/text_field.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/weekly_review.dart';

/// The intentions of one week, to check off and extend.
class IntentionsCard extends ConsumerStatefulWidget {
  const IntentionsCard({super.key, required this.week});

  final Day week;

  @override
  ConsumerState<IntentionsCard> createState() => _IntentionsCardState();
}

class _IntentionsCardState extends ConsumerState<IntentionsCard> {
  final _input = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final title = _input.text.trim();
    if (title.isEmpty) return;
    _input.clear();
    await ref.read(reviewRepositoryProvider).addIntention(widget.week, title);
    if (mounted) _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(reviewRepositoryProvider);
    final intentions = [
      for (final i in ref.watch(intentionsProvider).value ?? const <WeeklyIntention>[])
        if (i.weekStart == widget.week) i,
    ];
    return GlassPanel(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 10, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (intentions.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 8, 12),
              child: Text(l10n.reviewNoIntentions, style: context.text.bodySoft),
            ),
          for (final intention in intentions)
            Row(
              key: ValueKey(intention.id),
              children: [
                VCheck(
                  value: intention.done,
                  label: intention.title,
                  onChanged: (v) => repository.setIntentionDone(intention.id, done: v),
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: Text(
                    intention.title,
                    style: context.text.body.copyWith(
                      color: intention.done ? context.colors.inkFaint : null,
                      decoration: intention.done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
                IconOrb(
                  icon: VIcon.close,
                  label: l10n.reviewIntentionRemove,
                  size: 36,
                  quiet: true,
                  onTap: () async {
                    final place = await repository.deleteIntention(intention.id);
                    if (place != null && context.mounted) offerRestore(context, ref, [place]);
                  },
                ),
              ],
            ),
          const SizedBox(height: 4),
          VTextField(
            controller: _input,
            focusNode: _focus,
            hint: l10n.reviewIntentionHint,
            maxLength: 120,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _add(),
            suffix: Padding(
              padding: const EdgeInsetsDirectional.only(end: 1),
              child: IconOrb(icon: VIcon.plus, label: l10n.commonAdd, size: 38, onTap: _add),
            ),
          ),
        ],
      ),
    );
  }
}
