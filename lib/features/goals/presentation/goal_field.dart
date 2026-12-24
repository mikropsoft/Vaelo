import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/pickers.dart';
import '../domain/goal.dart';

/// Links a task or a habit to a goal.
class GoalField extends ConsumerWidget {
  const GoalField({super.key, required this.goalId, required this.onChanged});

  final int? goalId;
  final ValueChanged<int?> onChanged;

  static const _none = -1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final goals = ref.watch(goalsProvider).value ?? const <GoalItem>[];
    final goal = goals.where((g) => g.id == goalId).firstOrNull;
    return FormRow(
      icon: VIcon.goals,
      iconColor: goal == null ? null : colors.hueInk(goal.goal.hue),
      label: l10n.tasksFieldGoal,
      value: goal?.goal.title ?? l10n.commonNone,
      onTap: () async {
        final picked = await pickOption<int>(
          context,
          title: l10n.tasksFieldGoal,
          selected: goalId ?? _none,
          options: [
            PickOption(_none, l10n.tasksNoGoal, icon: VIcon.close),
            for (final g in goals)
              if (!g.goal.isCompleted || g.id == goalId)
                PickOption(
                  g.id,
                  g.goal.title,
                  icon: VIcon.goals,
                  color: colors.hueInk(g.goal.hue),
                ),
          ],
        );
        if (picked != null) onChanged(picked.value == _none ? null : picked.value);
      },
    );
  }
}
