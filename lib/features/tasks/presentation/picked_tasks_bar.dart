import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pressable.dart';

/// What to do with the picked tasks.
class PickedTasksBar extends StatelessWidget {
  const PickedTasksBar({
    super.key,
    required this.onDone,
    required this.onMove,
    required this.onChange,
    required this.onDelete,
  });

  final VoidCallback? onDone;
  final VoidCallback? onMove;
  final VoidCallback? onChange;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    // The words stand under the icons, where long ones have the most room.
    Widget action(VIcon icon, String label, VoidCallback? onTap, {bool danger = false}) {
      final ink = danger ? colors.danger : colors.ink;
      return Expanded(
        child: Pressable(
          onTap: onTap,
          semanticLabel: label,
          excludeChildSemantics: true,
          radius: 24,
          child: AnimatedOpacity(
            opacity: onTap == null ? 0.4 : 1,
            duration: Motion.quick,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: context.roomy(56)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    VIconView(icon, size: 20, color: ink),
                    const SizedBox(height: 4),
                    FitText(label, style: context.text.label.copyWith(color: ink)),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return GlassPanel(
      blur: true,
      fill: colors.sheet,
      radius: 32,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          action(VIcon.check, l10n.commonDone, onDone),
          action(VIcon.calendar, l10n.tasksMove, onMove),
          action(VIcon.pen, l10n.tasksChange, onChange),
          action(VIcon.trash, l10n.commonDelete, onDelete, danger: true),
        ],
      ),
    );
  }
}
