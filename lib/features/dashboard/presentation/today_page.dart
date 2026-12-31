import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/today_overview.dart';
import 'create_sheet.dart';
import 'customize_sheet.dart';
import 'day_arc.dart';
import 'day_tiles.dart';
import 'plan_tiles.dart';
import 'progress_tiles.dart';
import 'sparks.dart';
import 'today_tile.dart';

final todayOverviewProvider = Provider<AsyncValue<TodayOverview>>((ref) {
  final now = ref.watch(nowProvider);
  final hours = ref.watch(settingsProvider.select((s) => s.dayHours));
  final whole = ref.watch(snapshotProvider);
  if (whole.hasValue || whole.hasError) {
    return whole.whenData((data) => TodayOverview(data, now, hours: hours));
  }
  return ref
      .watch(firstSnapshotProvider)
      .whenData((data) => TodayOverview(data, now, hours: hours, isWhole: false));
});

class TodayPage extends ConsumerWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final now = ref.watch(nowProvider);
    final today = ref.watch(todayProvider);
    final name = ref.watch(settingsProvider.select((s) => s.displayName));
    final layout = ref.watch(settingsProvider.select((s) => s.dashboard));
    final overview = ref.watch(todayOverviewProvider);

    return VPage(
      title: greetingFor(l10n, now.hour, name),
      isTab: true,
      wide: true,
      actions: [
        IconOrb(
          icon: VIcon.search,
          label: l10n.commonSearch,
          onTap: () => context.push('/search'),
        ),
        IconOrb(
          icon: VIcon.settings,
          label: l10n.settingsTitle,
          onTap: () => context.push('/settings'),
        ),
      ],
      slivers: [
        PageBox(child: Text(context.fmt.longDay(today), style: context.text.bodySoft)),
        if (overview.value case final view?) ...[
          PageBox(
            top: 14,
            child: Entrance(child: _Hero(view: view)),
          ),
          const _QuickActions(),
          PageCards(
            children: [
              for (final (i, tile) in layout.visible.indexed)
                if (buildTile(context, tile, view) case final child?)
                  Entrance(key: ValueKey(tile), index: i + 2, child: child),
            ],
          ),
          PageBox(
            top: 18,
            child: Center(
              child: VButton(
                label: l10n.dashCustomize,
                icon: VIcon.grip,
                kind: ButtonKind.quiet,
                compact: true,
                onTap: () => showCustomizeSheet(context),
              ),
            ),
          ),
        ] else
          PageBox(
            top: 14,
            child: AsyncBody(
              value: overview,
              onRetry: () => ref.invalidate(databaseProvider),
              builder: (_, _) => const SizedBox.shrink(),
            ),
          ),
      ],
    );
  }
}

/// Null when a tile has nothing to say right now.
Widget? buildTile(BuildContext context, DashboardTile tile, TodayOverview view) =>
    switch (tile) {
      DashboardTile.money when !view.isWhole => _WaitingTile(context.l10n.dashMoney),
      DashboardTile.mood when !view.isWhole => _WaitingTile(context.l10n.dashMood),
      DashboardTile.intentions when !view.isWhole => _WaitingTile(context.l10n.dashIntentions),
      DashboardTile.agenda => AgendaTileCard(view: view),
      DashboardTile.overdue => view.overdue.isEmpty ? null : OverdueCard(view: view),
      DashboardTile.habits => HabitsCard(view: view),
      DashboardTile.goals => GoalsCard(view: view),
      DashboardTile.focus => FocusCard(view: view),
      DashboardTile.money => MoneyCard(view: view),
      DashboardTile.mood => MoodCard(view: view),
      DashboardTile.intentions => IntentionsTile(view: view),
      DashboardTile.memories => view.memories.isEmpty ? null : MemoriesCard(view: view),
      DashboardTile.spark => SparkCard(day: view.today),
    };

/// Holds the place of a tile whose data is still being read.
class _WaitingTile extends StatelessWidget {
  const _WaitingTile(this.title);

  final String title;

  @override
  Widget build(BuildContext context) =>
      TodayTile(title: title, child: const SizedBox(height: 52));
}

class _Hero extends StatelessWidget {
  const _Hero({required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final completion = view.completion;
    return GlassPanel(
      strong: true,
      padding: const EdgeInsetsDirectional.fromSTEB(18, 18, 18, 20),
      child: Column(
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: DayArc(
              completion: completion ?? 0,
              dayProgress: view.dayProgress,
              semanticLabel: l10n.dashArcLabel,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (completion == null)
                    Text(l10n.dashNothingPlanned, style: context.text.heading)
                  else ...[
                    Text(
                      context.fmt.percent(completion),
                      textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.15),
                      style: context.text.hero,
                    ),
                    const SizedBox(height: 4),
                    Text(l10n.dashDone, style: context.text.caption),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _HeroFigure(
                icon: VIcon.tasks,
                value: '${view.report.plannedDone}/${view.report.plannedTasks.length}',
                label: l10n.navTasks,
              ),
              _HeroFigure(
                icon: VIcon.habits,
                value: '${view.habitsDone}/${view.habits.length}',
                label: l10n.navHabits,
              ),
              _HeroFigure(
                icon: VIcon.focus,
                value: context.fmt.duration(view.report.focusMinutes),
                label: l10n.moduleFocus,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroFigure extends StatelessWidget {
  const _HeroFigure({required this.icon, required this.value, required this.label});

  final VIcon icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: MergeSemantics(
      child: Column(
        children: [
          VIconView(icon, size: 19, color: context.colors.accent),
          const SizedBox(height: 6),
          FitText(value, style: context.text.figure.copyWith(fontSize: 18)),
          FitText(label, style: context.text.caption),
        ],
      ),
    ),
  );
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.only(top: 9),
    sliver: SliverToBoxAdapter(
      child: ChipRail(
        padding: pageGutter(context),
        children: [
          for (final action in quickActions(context.l10n))
            VChip(
              label: action.label,
              icon: action.icon,
              color: context.colors.hue(action.hue),
              onTap: () => action.run(context),
            ),
        ],
      ),
    ),
  );
}
