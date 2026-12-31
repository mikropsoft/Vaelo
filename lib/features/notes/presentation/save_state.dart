import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';

/// Whether what was written is stored, or when that was.
class SaveState extends ConsumerWidget {
  const SaveState({
    super.key,
    required this.saving,
    required this.failed,
    required this.updatedAt,
  });

  final bool saving;
  final bool failed;
  final DateTime? updatedAt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final at = updatedAt;
    final text = failed
        ? l10n.saveRetrying
        : saving
        ? l10n.notesSaving
        : at == null
        ? ''
        : l10n.notesEditedAt(
            Day.of(at) == ref.watch(todayProvider)
                ? fmt.timeOf(at)
                : fmt.relative(Day.of(at), ref.watch(todayProvider)),
          );
    return AnimatedSwitcher(
      duration: Motion.quick,
      child: Align(
        key: ValueKey(text),
        alignment: AlignmentDirectional.centerStart,
        child: FitText(
          text,
          maxLines: 2,
          style: context.text.caption.copyWith(color: failed ? context.colors.danger : null),
        ),
      ),
    );
  }
}
