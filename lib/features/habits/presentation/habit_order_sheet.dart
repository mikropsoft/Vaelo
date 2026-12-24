import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../domain/habit.dart';

Future<void> showHabitOrder(BuildContext context) =>
    showVSheet<void>(context, builder: (context) => const _HabitOrderSheet());

class _HabitOrderSheet extends ConsumerStatefulWidget {
  const _HabitOrderSheet();

  @override
  ConsumerState<_HabitOrderSheet> createState() => _HabitOrderSheetState();
}

class _HabitOrderSheetState extends ConsumerState<_HabitOrderSheet> {
  late final List<Habit> _habits = [
    for (final habit in ref.read(habitsProvider).value ?? const <Habit>[])
      if (!habit.isArchived) habit,
  ];

  void _move(int from, int to) {
    setState(() => _habits.insert(to, _habits.removeAt(from)));
    ref.read(habitRepositoryProvider).reorder([for (final habit in _habits) habit.id]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return VSheet(
      title: l10n.habitsReorder,
      scrollable: false,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(),
      ),
      child: ReorderableList(
        shrinkWrap: true,
        itemCount: _habits.length,
        onReorderItem: _move,
        itemBuilder: (context, i) {
          final habit = _habits[i];
          return Padding(
            key: ValueKey(habit.id),
            padding: const EdgeInsets.only(bottom: 8),
            child: ReorderableDragStartListener(
              index: i,
              child: GlassPanel(
                radius: 20,
                shadow: false,
                padding: const EdgeInsetsDirectional.fromSTEB(17, 13, 16, 13),
                child: Row(
                  children: [
                    VIconView(VIcon.grip, size: 20, color: colors.inkFaint),
                    const SizedBox(width: 14),
                    VIconView(
                      VIcon.parse(habit.icon),
                      size: 20,
                      color: colors.hueInk(habit.hue),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(habit.name, style: context.text.label)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
