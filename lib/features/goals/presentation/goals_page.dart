import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/order_sheet.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../domain/goal.dart';
import 'goal_editor.dart';
import 'goal_widgets.dart';

class GoalsPage extends ConsumerStatefulWidget {
  const GoalsPage({super.key});

  @override
  ConsumerState<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends ConsumerState<GoalsPage> {
  bool _completed = false;
  GoalHorizon? _horizon;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final goals = ref.watch(goalsProvider);
    final open = [
      for (final item in goals.value ?? const <GoalItem>[])
        if (!item.goal.isCompleted) item,
    ];
    return VPage(
      title: l10n.goalsTitle,
      actions: [
        if (open.length > 1)
          IconOrb(
            icon: VIcon.grip,
            label: l10n.habitsReorder,
            onTap: () => showOrderSheet<GoalItem>(
              context,
              items: open,
              look: (context, item) => (
                icon: VIcon.goals,
                color: context.colors.hueInk(item.goal.hue),
                label: item.goal.title,
              ),
              onOrder: (goals) =>
                  ref.read(goalRepositoryProvider).reorder([for (final goal in goals) goal.id]),
            ),
          ),
        IconOrb(icon: VIcon.plus, label: l10n.goalsNew, onTap: () => showGoalEditor(context)),
      ],
      slivers: [
        PageBox(
          top: 4,
          child: SegmentedGlass(
            value: _completed,
            onChanged: (v) => setState(() => _completed = v),
            segments: [Segment(false, l10n.goalsActive), Segment(true, l10n.goalsCompleted)],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: 7),
          sliver: SliverToBoxAdapter(
            child: ChipRail(
              padding: pageGutter(context),
              children: [
                for (final (value, label) in [
                  (null, l10n.commonAll),
                  (GoalHorizon.short, l10n.goalsShortTerm),
                  (GoalHorizon.long, l10n.goalsLongTerm),
                ])
                  VChip(
                    label: label,
                    selected: _horizon == value,
                    onTap: () => setState(() => _horizon = value),
                  ),
              ],
            ),
          ),
        ),
        PageBox(
          top: 16,
          child: AsyncBody(
            value: goals,
            onRetry: () => ref.invalidate(goalsProvider),
            builder: (context, all) {
              final visible = [
                for (final item in all)
                  if (item.goal.isCompleted == _completed &&
                      (_horizon == null || item.goal.horizon == _horizon))
                    item,
              ];
              if (visible.isEmpty) return _empty(context);
              return Column(
                children: [
                  for (final (i, item) in visible.indexed)
                    Padding(
                      key: ValueKey(item.id),
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Entrance(
                        index: i,
                        child: GoalCard(item: item),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _empty(BuildContext context) {
    final l10n = context.l10n;
    return _completed
        ? EmptyState(
            icon: VIcon.trophy,
            title: l10n.goalsEmptyCompletedTitle,
            message: l10n.goalsEmptyCompletedMessage,
          )
        : EmptyState(
            icon: VIcon.goals,
            title: l10n.goalsEmptyTitle,
            message: l10n.goalsEmptyMessage,
            actionLabel: l10n.goalsNew,
            onAction: () => showGoalEditor(context),
          );
  }
}

class GoalCard extends ConsumerWidget {
  const GoalCard({super.key, required this.item});

  final GoalItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final goal = item.goal;
    final today = ref.watch(todayProvider);
    final deadline = goalDeadline(context.fmt, goal, today);
    final category = ref.watch(categoryByIdProvider)[goal.categoryId];

    return GlassPanel(
      tint: colors.hue(goal.hue),
      onTap: () => context.push('/goals/${goal.id}'),
      child: Row(
        children: [
          Hero(
            tag: 'goal-${goal.id}',
            flightShuttleBuilder: (_, _, _, from, _) => from.widget,
            child: GoalRing(item: item),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FitText.words(
                  goal.title,
                  maxLines: 3,
                  style: context.text.heading.copyWith(fontSize: 17.5),
                ),
                const SizedBox(height: 4),
                Text(goalProgressLabel(context.fmt, item), style: context.text.caption),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    if (deadline != null)
                      _Fact(
                        icon: goal.isCompleted ? VIcon.check : VIcon.clock,
                        text: deadline.text,
                        color: deadline.late ? colors.danger : null,
                      ),
                    if (category != null)
                      _Fact(
                        icon: VIcon.parse(category.icon),
                        text: context.categoryName(category),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text, this.color});

  final VIcon icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ink = color ?? context.colors.inkSoft;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        VIconView(icon, size: 14, color: ink),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.caption.copyWith(color: ink),
          ),
        ),
      ],
    );
  }
}
