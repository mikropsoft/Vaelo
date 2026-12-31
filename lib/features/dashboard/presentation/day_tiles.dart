import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../../finance/domain/finance_summary.dart';
import '../../finance/presentation/budget_widgets.dart';
import '../../finance/presentation/entry_editor.dart';
import '../../finance/presentation/finance_providers.dart';
import '../../journal/presentation/mood_face.dart';
import '../../timeline/domain/timeline.dart';
import '../../timeline/presentation/moment_labels.dart';
import '../domain/today_overview.dart';
import 'sparks.dart';
import 'today_tile.dart';

class MoneyCard extends ConsumerWidget {
  const MoneyCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final month = view.month;
    final budgets = view.budgets;
    final overall = budgets.where((b) => b.budget.categoryId == null).firstOrNull;
    final tight = budgets
        .where((b) => b.budget.categoryId != null && b.level != BudgetLevel.calm)
        .firstOrNull;
    final renewal = view.nextRenewal;
    if (month.entries.isEmpty) {
      return TodayTile(
        title: l10n.dashMoney,
        onTap: () => context.push('/finance'),
        child: TileInvite(
          text: l10n.dashMoneyEmpty(fmt.month(view.moneyMonth)),
          onTap: () => showEntryEditor(context),
        ),
      );
    }
    return TodayTile(
      title: l10n.dashMoney,
      onTap: () => context.push('/finance'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: fmt.money(month.expense),
                  style: context.text.figure.copyWith(fontFeatures: tabularFigures),
                ),
                TextSpan(
                  text: '  ${l10n.dashMoneySpent(fmt.month(view.moneyMonth))}',
                  style: context.text.caption,
                ),
              ],
            ),
          ),
          if (overall != null) ...[
            const SizedBox(height: 14),
            BudgetBar(status: overall, name: l10n.financeOverallBudget),
          ],
          if (tight != null) ...[const SizedBox(height: 14), CategoryBudgetBar(status: tight)],
          if (renewal != null) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                VIconView(VIcon.repeat, size: 15, color: context.colors.inkSoft),
                const SizedBox(width: 7),
                Expanded(
                  child: FitText(
                    l10n.subsNext(renewal.name, fmt.relative(renewal.nextDue, view.today)),
                    maxLines: 3,
                    style: context.text.caption,
                  ),
                ),
                const SizedBox(width: 10),
                Text(fmt.money(renewal.amount), style: context.text.caption),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class MoodCard extends ConsumerWidget {
  const MoodCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final journal = view.journal;
    final review = view.reviewDue;
    return TodayTile(
      title: l10n.dashMood,
      trailing: LinkAction(
        label: journal == null ? l10n.journalWrite : l10n.journalContinue,
        onTap: () => context.push('/journal/${view.today.iso}'),
      ),
      child: Column(
        children: [
          const SizedBox(height: 4),
          MoodPicker(
            value: journal?.entry.mood,
            size: 44,
            onChanged: (mood) => ref.read(journalRepositoryProvider).setMood(view.today, mood),
          ),
          if (review != null) ...[
            const SizedBox(height: 16),
            Pressable(
              onTap: () => context.push('/review?week=${review.iso}'),
              child: Row(
                children: [
                  IconBadge(icon: VIcon.review, color: context.colors.accent, size: 40),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.dashReviewReady, style: context.text.label),
                        Text(l10n.dashReviewReadyMessage, style: context.text.caption),
                      ],
                    ),
                  ),
                  VIconView(VIcon.forward, size: 16, color: context.colors.inkFaint),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class IntentionsTile extends ConsumerWidget {
  const IntentionsTile({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    void open() => context.push('/review?week=${view.week.start.iso}');
    return TodayTile(
      title: l10n.dashIntentions,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (view.intentions.isEmpty) TileInvite(text: l10n.dashIntentionsEmpty, onTap: open),
          for (final intention in view.intentions)
            Row(
              children: [
                TileOutdent(
                  child: VCheck(
                    value: intention.done,
                    label: intention.title,
                    onChanged: (v) => ref
                        .read(reviewRepositoryProvider)
                        .setIntentionDone(intention.id, done: v),
                  ),
                ),
                Expanded(
                  child: Text(
                    intention.title,
                    style: context.text.body.copyWith(
                      color: intention.done ? context.colors.inkFaint : null,
                      decoration: intention.done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// What was written and reached on this day in the past.
class MemoriesCard extends StatelessWidget {
  const MemoriesCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return TodayTile(
      title: l10n.dashMemories,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, memory) in view.memories.indexed) ...[
            if (i > 0) const SizedBox(height: 14),
            Text(
              [
                memory.monthsAgo < 12
                    ? l10n.dashMonthsAgo(memory.monthsAgo)
                    : l10n.dashYearsAgo(memory.monthsAgo ~/ 12),
                fmt.date(memory.day),
              ].join('  ·  '),
              style: context.text.caption,
            ),
            for (final moment in memory.moments) _MemoryLine(moment: moment),
          ],
        ],
      ),
    );
  }
}

class _MemoryLine extends StatelessWidget {
  const _MemoryLine({required this.moment});

  final TimelineMoment moment;

  @override
  Widget build(BuildContext context) {
    final style = kindStyle(context.l10n, moment.kind);
    final (:what, :title) = momentText(context.fmt, moment);
    return Pressable(
      onTap: () => context.push(momentRoute(moment)),
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Row(
          children: [
            IconBadge(icon: style.icon, color: context.colors.hue(style.hue), size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    FitText.words(title, maxLines: 3, style: context.text.label),
                  Text(what, style: context.text.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SparkCard extends StatelessWidget {
  const SparkCard({super.key, required this.day});

  final Day day;

  @override
  Widget build(BuildContext context) => GlassPanel(
    tint: context.colors.aura.end,
    padding: const EdgeInsets.all(20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VIconView(VIcon.spark, size: 24, color: context.colors.accent),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.dashSpark, style: context.text.caption),
              const SizedBox(height: 4),
              Text(
                sparkFor(context.l10n, day),
                style: context.text.heading.copyWith(
                  fontWeight: FontWeight.w500,
                  height: context.text.leading(1.3),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
