import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/states.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../domain/achievement.dart';
import '../domain/experience.dart';
import '../domain/metrics.dart';
import 'achievement_labels.dart';
import 'aura_picker.dart';
import 'badge_medal.dart';
import 'xp_tile.dart';

class AchievementsPage extends ConsumerWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final snapshot = ref.watch(snapshotProvider);
    return VPage(
      title: l10n.achTitle,
      slivers: [
        if (snapshot.value case final data?)
          ..._content(context, data)
        else
          PageBox(
            child: AsyncBody(value: snapshot, builder: (_, _) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  List<Widget> _content(BuildContext context, DataSnapshot data) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final metrics = measureActivity(data);
    final unlocked = {for (final unlock in data.unlocks) unlock.key: unlock};
    final week = DayRange(data.today.addDays(-6), data.today);
    return [
      PageBox(
        top: 4,
        child: Entrance(child: _LevelCard(level: data.level)),
      ),
      PageBox(
        top: 14,
        child: Entrance(
          index: 1,
          child: GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.achXpWeek, style: context.text.heading),
                const SizedBox(height: 20),
                BarChart(
                  height: 140,
                  points: [
                    for (final day in week.days)
                      ChartPoint(
                        fmt.shortWeekday(day),
                        data.xp
                            .where((e) => e.day == day)
                            .fold(0, (sum, e) => sum + e.amount)
                            .toDouble(),
                        detail: fmt.weekdayDate(day),
                      ),
                  ],
                  format: (v) => l10n.achXpTotal(fmt.number(v.round())),
                  axisFormat: (v) => fmt.number(v.round()),
                  semanticLabel: l10n.achXpWeek,
                ),
              ],
            ),
          ),
        ),
      ),
      PageBox(
        child: SectionHeader(
          title: l10n.achBadges,
          trailing: Text(
            l10n.achUnlockedCount('${unlocked.length}', '${Achievement.values.length}'),
            style: context.text.labelSoft,
          ),
        ),
      ),
      for (final group in AchievementGroup.values)
        PageBox(
          bottom: 14,
          child: GlassPanel(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 16, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 6, bottom: 14),
                  child: Text(groupLabel(l10n, group), style: context.text.label),
                ),
                _BadgeGrid(
                  badges: [
                    for (final badge in Achievement.values)
                      if (badge.group == group) badge,
                  ],
                  metrics: metrics,
                  unlocked: unlocked,
                ),
              ],
            ),
          ),
        ),
      PageBox(child: SectionHeader(title: l10n.achRewards, top: 12)),
      PageBox(bottom: 12, child: Text(l10n.achRewardsMessage, style: context.text.bodySoft)),
      const PageBox(child: AuraPicker()),
      PageBox(
        child: SectionHeader(
          title: l10n.achHistory,
          trailing: data.xp.length <= 6
              ? null
              : LinkAction(
                  label: l10n.commonSeeAll,
                  onTap: () => context.push('/achievements/history'),
                ),
        ),
      ),
      PageBox(
        child: data.xp.isEmpty
            ? Text(l10n.achHistoryEmpty, style: context.text.bodySoft)
            : GlassPanel(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    for (final event in newestFirst(data.xp).take(6)) XpTile(event: event),
                  ],
                ),
              ),
      ),
    ];
  }
}

List<XpEvent> newestFirst(List<XpEvent> events) =>
    [...events]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.level});

  final LevelProgress level;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return GlassPanel(
      strong: true,
      padding: const EdgeInsets.all(22),
      child: FigureRow(
        size: 108,
        figure: ProgressRing(
          value: level.progress,
          size: 108,
          stroke: 10,
          semanticLabel: l10n.achLevel('${level.level}'),
          child: Text('${level.level}', style: context.text.hero.copyWith(fontSize: 42)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FitText(l10n.achLevel('${level.level}'), maxLines: null, style: context.text.title),
            const SizedBox(height: 2),
            Text(l10n.achXpTotal(fmt.number(level.totalXp)), style: context.text.labelSoft),
            const SizedBox(height: 8),
            Text(
              l10n.achToNext(fmt.number(level.toNext), '${level.level + 1}'),
              style: context.text.caption,
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeGrid extends StatelessWidget {
  const _BadgeGrid({required this.badges, required this.metrics, required this.unlocked});

  final List<Achievement> badges;
  final ActivityMetrics metrics;
  final Map<String, AchievementUnlock> unlocked;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = (constraints.maxWidth / 104).floor().clamp(2, 6);
      final width = constraints.maxWidth / columns;
      return Wrap(
        runSpacing: 14,
        children: [
          for (final badge in badges)
            SizedBox(
              width: width,
              child: _BadgeCell(
                badge: badge,
                progress: badge.progressIn(metrics),
                unlock: unlocked[badge.name],
                onTap: () => _showBadge(context, badge),
              ),
            ),
        ],
      );
    },
  );

  void _showBadge(BuildContext context, Achievement badge) {
    final value = badge.valueIn(metrics);
    final unlock = unlocked[badge.name];
    showVSheet<void>(
      context,
      builder: (context) => _BadgeSheet(badge: badge, value: value, unlock: unlock),
    );
  }
}

class _BadgeCell extends StatelessWidget {
  const _BadgeCell({
    required this.badge,
    required this.progress,
    required this.unlock,
    required this.onTap,
  });

  final Achievement badge;
  final double progress;
  final AchievementUnlock? unlock;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = badgeText(l10n, badge).name;
    return Pressable(
      onTap: onTap,
      semanticLabel: '$name, ${unlock == null ? l10n.achLocked : l10n.achUnlockedTitle}',
      excludeChildSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            BadgeMedal(badge: badge, earned: unlock != null, progress: progress),
            const SizedBox(height: 8),
            FitText(
              name,
              maxLines: 3,
              textAlign: TextAlign.center,
              style: context.text.caption.copyWith(
                color: unlock == null ? null : context.colors.ink,
                fontWeight: FontWeight.w500,
                height: context.text.leading(1.25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeSheet extends StatelessWidget {
  const _BadgeSheet({required this.badge, required this.value, required this.unlock});

  final Achievement badge;
  final int value;
  final AchievementUnlock? unlock;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = badgeText(l10n, badge);
    final progress = (value / badge.target).clamp(0.0, 1.0);
    return VSheet(
      child: Column(
        children: [
          const SizedBox(height: 10),
          BadgeMedal(badge: badge, earned: unlock != null, progress: progress, size: 124),
          const SizedBox(height: 20),
          Text(text.name, style: context.text.title),
          const SizedBox(height: 4),
          Text(text.info, textAlign: TextAlign.center, style: context.text.bodySoft),
          const SizedBox(height: 20),
          ProgressBar(
            value: unlock == null ? progress : 1,
            color: context.colors.hue(groupHue(badge.group)),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  unlock == null
                      ? l10n.achProgress(
                          context.fmt.number(value > badge.target ? badge.target : value),
                          context.fmt.number(badge.target),
                        )
                      : l10n.achUnlockedOn(context.fmt.date(unlock!.day)),
                  style: context.text.labelSoft,
                ),
              ),
              if (badge.xp > 0)
                Text(
                  l10n.achReward('${badge.xp}'),
                  style: context.text.label.copyWith(color: context.colors.accent),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
