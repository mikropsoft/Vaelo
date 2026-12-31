import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/states.dart';
import '../domain/finance.dart';
import 'finance_providers.dart';
import 'price_label.dart';
import 'subscription_editor.dart';

String cycleSuffix(AppLocalizations l10n, BillingCycle cycle) => switch (cycle) {
  BillingCycle.weekly => l10n.subsPerWeekShort,
  BillingCycle.monthly => l10n.subsPerMonthShort,
  BillingCycle.quarterly => l10n.subsPerQuarterShort,
  BillingCycle.yearly => l10n.subsPerYearShort,
};

/// How often it comes, with a number of its own if that is not every time.
String cycleLabel(AppLocalizations l10n, BillingCycle cycle, int interval) =>
    switch ((cycle, interval)) {
      (BillingCycle.weekly, 1) => l10n.tasksRepeatWeekly,
      (BillingCycle.weekly, _) => l10n.tasksRepeatWeeks(interval),
      (BillingCycle.monthly, 1) => l10n.tasksRepeatMonthly,
      (BillingCycle.monthly, _) => l10n.tasksRepeatMonths(interval),
      (BillingCycle.quarterly, _) => l10n.tasksRepeatMonths(3 * interval),
      (BillingCycle.yearly, 1) => l10n.tasksRepeatYearly,
      (BillingCycle.yearly, _) => l10n.tasksRepeatYears(interval),
    };

class SubscriptionsPage extends ConsumerWidget {
  const SubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final subscriptions = ref.watch(subscriptionsProvider);
    final totals = ref.watch(subscriptionTotalsProvider);
    return VPage(
      title: l10n.subsTitle,
      actions: [
        IconOrb(
          icon: VIcon.plus,
          label: l10n.subsNew,
          onTap: () => showSubscriptionEditor(context),
        ),
      ],
      slivers: [
        PageBox(
          top: 6,
          child: AsyncBody(
            value: subscriptions,
            onRetry: () => ref.invalidate(subscriptionsProvider),
            builder: (context, all) {
              if (all.isEmpty) {
                return EmptyState(
                  icon: VIcon.repeat,
                  title: l10n.subsEmptyTitle,
                  message: l10n.subsEmptyMessage,
                  actionLabel: l10n.subsNew,
                  onAction: () => showSubscriptionEditor(context),
                );
              }
              List<Subscription> due(EntryKind kind) => [
                for (final sub in all)
                  if (sub.isRunning && sub.kind == kind) sub,
              ]..sort((a, b) => a.nextDue.compareTo(b.nextDue));
              final active = due(EntryKind.expense);
              final incomes = due(EntryKind.income);
              final paused = all.where((s) => s.paused && !s.isOver).toList();
              final over = all.where((s) => s.isOver).toList();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StatRow(
                    children: [
                      StatTile(
                        icon: VIcon.repeat,
                        value: fmt.money(totals.monthly),
                        label: l10n.subsPerMonth,
                      ),
                      StatTile(
                        icon: VIcon.calendar,
                        color: colors.aura.end,
                        value: fmt.money(totals.yearly),
                        label: l10n.subsPerYear,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.subsBookedOnce, style: context.text.caption),
                  if (active.isNotEmpty) SectionHeader(title: l10n.subsUpcoming),
                  for (final (i, sub) in active.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Entrance(
                        index: i,
                        child: _SubscriptionTile(sub: sub),
                      ),
                    ),
                  if (incomes.isNotEmpty) SectionHeader(title: l10n.subsIncome),
                  for (final (i, sub) in incomes.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Entrance(
                        index: active.length + i,
                        child: _SubscriptionTile(sub: sub),
                      ),
                    ),
                  for (final (title, list) in [
                    (l10n.subsPaused, paused),
                    (l10n.subsOver, over),
                  ])
                    if (list.isNotEmpty) ...[
                      SectionHeader(title: title),
                      for (final sub in list)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _SubscriptionTile(sub: sub),
                        ),
                    ],
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SubscriptionTile extends ConsumerWidget {
  const _SubscriptionTile({required this.sub});

  final Subscription sub;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final today = ref.watch(todayProvider);
    final soon = sub.isRunning && sub.nextDue.difference(today) <= 3;
    final next = context.fmt.relative(sub.nextDue, today);
    final calendar = sub.calendar;
    final number = sub.untilDay == null || sub.isOver
        ? null
        : calendar.within(DayRange(sub.startDay, sub.nextDue)).length;
    return GlassPanel(
      onTap: () => showSubscriptionEditor(context, subscription: sub),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: colors.hue(sub.hue).withValues(alpha: sub.isRunning ? 0.26 : 0.12),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                sub.name.characters.take(1).toUpperCase().string,
                style: context.text.heading,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: AmountRow(
              amount: PriceLabel(
                amount: sub.amount,
                per: sub.interval == 1
                    ? cycleSuffix(l10n, sub.cycle)
                    : cycleLabel(l10n, sub.cycle, sub.interval),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FitText.words(
                    sub.name,
                    maxLines: 2,
                    style: context.text.bodyStrong.copyWith(
                      color: sub.isRunning ? null : colors.inkSoft,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    [
                      sub.isOver
                          ? l10n.subsOver
                          : sub.paused
                          ? l10n.subsPaused
                          : sub.isIncome
                          ? l10n.subsIncomeNext(next)
                          : l10n.subsRenews(next),
                      if (number != null)
                        l10n.subsInstalment(
                          context.fmt.number(number),
                          context.fmt.number(calendar.times!),
                        ),
                    ].join('  ·  '),
                    style: context.text.caption.copyWith(color: soon ? colors.accent : null),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
