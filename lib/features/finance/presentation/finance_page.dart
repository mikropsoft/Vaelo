import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/states.dart';
import '../domain/finance_summary.dart';
import 'accounts_card.dart';
import 'budget_widgets.dart';
import 'entry_editor.dart';
import 'entry_tile.dart';
import 'finance_providers.dart';
import 'price_label.dart';

class FinancePage extends ConsumerStatefulWidget {
  const FinancePage({super.key});

  @override
  ConsumerState<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends ConsumerState<FinancePage> {
  Day? _month;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = ref.watch(todayProvider);
    final current = ref.watch(moneyMonthProvider);
    final month = _month ?? current;
    final entries = ref.watch(entriesProvider);
    final summary = ref.watch(monthSummaryProvider(month));
    final budgets = ref.watch(monthBudgetsProvider(month));
    final isEmpty = entries.hasValue && entries.value!.isEmpty;

    return VPage(
      title: l10n.financeTitle,
      wide: true,
      actions: [
        IconOrb(
          icon: VIcon.clock,
          label: l10n.financeHistory,
          onTap: () => context.push('/finance/history'),
        ),
        IconOrb(
          icon: VIcon.plus,
          label: l10n.financeAdd,
          onTap: () => showEntryEditor(context),
        ),
      ],
      slivers: [
        PageBox(
          top: 2,
          slim: true,
          child: MonthSwitcher(
            month: month,
            last: current,
            detail: ref.watch(moneyMonthsProvider).isCalendar
                ? null
                : context.fmt.range(summary.range),
            onChanged: (m) => setState(() => _month = m),
          ),
        ),
        if (!entries.hasValue)
          PageBox(
            top: 12,
            child: AsyncBody(
              value: entries,
              onRetry: () => ref.invalidate(entriesProvider),
              builder: (_, _) => const SizedBox.shrink(),
            ),
          )
        else ...[
          PageCards(
            top: 10,
            children: [
              Entrance(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _MonthHero(
                      summary: summary,
                      overall: budgets.where((b) => b.budget.categoryId == null).firstOrNull,
                      current: month == current,
                    ),
                    BudgetWarnings(statuses: budgets),
                  ],
                ),
              ),
              Entrance(index: 1, child: _Budgets(statuses: budgets)),
              const Entrance(index: 2, child: AccountsCard()),
              const Entrance(index: 2, child: _SubscriptionsCard()),
              if (summary.expense > 0) Entrance(index: 3, child: _Categories(summary: summary)),
              if (!isEmpty) Entrance(index: 4, child: _Trend(month: month)),
            ],
          ),
          if (isEmpty)
            PageBox(
              top: 14,
              child: EmptyState(
                icon: VIcon.wallet,
                title: l10n.financeEmptyTitle,
                message: l10n.financeEmptyMessage,
                actionLabel: l10n.financeAdd,
                onAction: () => showEntryEditor(context),
              ),
            )
          else if (summary.entries.isNotEmpty) ...[
            PageBox(
              child: SectionHeader(
                title: l10n.financeRecent,
                trailing: LinkAction(
                  label: l10n.commonSeeAll,
                  onTap: () => context.push('/finance/history'),
                ),
              ),
            ),
            PageBox(
              child: GlassPanel(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    for (final entry in summary.entries.take(6))
                      EntryTile(entry: entry, day: context.fmt.relative(entry.day, today)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class _MonthHero extends StatelessWidget {
  const _MonthHero({required this.summary, required this.overall, required this.current});

  final FinanceSummary summary;
  final BudgetStatus? overall;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final text = context.text;
    final colors = context.colors;
    return GlassPanel(
      strong: true,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(current ? l10n.financeNet : l10n.financeNetPast, style: text.labelSoft),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: AnimatedValue(
              value: summary.net.toDouble(),
              duration: Motion.slow,
              builder: (context, v) => Text(
                fmt.money(v.round()),
                style: text.hero.copyWith(fontFeatures: tabularFigures),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _Flow(
                  icon: VIcon.arrowDownLeft,
                  color: colors.success,
                  label: l10n.financeIncomes,
                  amount: fmt.money(summary.income),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Flow(
                  icon: VIcon.arrowUpRight,
                  color: colors.accent,
                  label: l10n.financeExpenses,
                  amount: fmt.money(summary.expense),
                ),
              ),
            ],
          ),
          if (overall case final status?) ...[
            const SizedBox(height: 18),
            BudgetBar(status: status, name: l10n.financeOverallBudget),
          ],
          if (current && summary.upcomingRenewals > 0) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                VIconView(VIcon.repeat, size: 15, color: colors.inkSoft),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    l10n.financeUpcomingRenewals(fmt.money(summary.upcomingRenewals)),
                    style: text.caption,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Flow extends StatelessWidget {
  const _Flow({
    required this.icon,
    required this.color,
    required this.label,
    required this.amount,
  });

  final VIcon icon;
  final Color color;
  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconBadge(icon: icon, color: color, size: 36),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FitText(label, style: context.text.caption),
            FitText(
              amount,
              style: context.text.bodyStrong.copyWith(fontFeatures: tabularFigures),
            ),
          ],
        ),
      ),
    ],
  );
}

class _Budgets extends StatelessWidget {
  const _Budgets({required this.statuses});

  final List<BudgetStatus> statuses;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final perCategory = statuses.where((s) => s.budget.categoryId != null).toList()
      ..sort((a, b) => b.ratio.compareTo(a.ratio));
    void open() => context.push('/finance/budgets');
    if (statuses.isEmpty) {
      return GlassPanel(
        onTap: open,
        child: Row(
          children: [
            IconBadge(icon: VIcon.goals, color: context.colors.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.financeBudgetsSet, style: context.text.bodyStrong),
                  Text(l10n.financeBudgetsEmpty, style: context.text.caption),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SplitRow(
            start: Text(l10n.financeBudgets, style: context.text.heading),
            end: LinkAction(label: l10n.financeBudgetsEdit, onTap: open),
          ),
          for (final status in perCategory)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: CategoryBudgetBar(status: status),
            ),
        ],
      ),
    );
  }
}

class _SubscriptionsCard extends ConsumerWidget {
  const _SubscriptionsCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final totals = ref.watch(subscriptionTotalsProvider);
    final next = [...totals.active]..sort((a, b) => a.nextDue.compareTo(b.nextDue));
    return GlassPanel(
      onTap: () => context.push('/finance/subscriptions'),
      child: Row(
        children: [
          IconBadge(icon: VIcon.repeat, color: context.colors.aura.end),
          const SizedBox(width: 14),
          Expanded(
            child: AmountRow(
              amount: next.isEmpty
                  ? null
                  : PriceLabel(amount: totals.monthly, per: l10n.subsPerMonth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FitText(l10n.subsTitle, style: context.text.bodyStrong),
                  FitText(
                    next.isEmpty
                        ? l10n.subsActiveCount(0)
                        : l10n.subsNext(
                            next.first.name,
                            fmt.relative(next.first.nextDue, ref.watch(todayProvider)),
                          ),
                    maxLines: 3,
                    style: context.text.caption,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          VIconView(VIcon.forward, size: 16, color: context.colors.inkFaint),
        ],
      ),
    );
  }
}

class _Categories extends ConsumerWidget {
  const _Categories({required this.summary});

  final FinanceSummary summary;

  static const _shown = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final lookup = ref.watch(categoryByIdProvider);
    final sorted = summary.expenseByCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final parts = [
      for (final MapEntry(key: id, value: amount) in sorted.take(_shown))
        (
          name: context.categoryName(lookup[id]),
          amount: amount,
          color: lookup[id] == null ? colors.inkFaint : colors.hue(lookup[id]!.hue),
        ),
      if (sorted.length > _shown)
        (
          name: l10n.financeOther,
          amount: sorted.skip(_shown).fold(0, (sum, e) => sum + e.value),
          color: colors.inkFaint,
        ),
    ];

    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.financeCategories, style: context.text.heading),
          const SizedBox(height: 18),
          FigureRow(
            size: 128,
            figure: DonutChart(
              size: 128,
              semanticLabel: l10n.financeCategories,
              slices: [for (final p in parts) DonutSlice(p.amount.toDouble(), p.color)],
              child: FitText(
                fmt.compactMoney(summary.expense),
                style: context.text.figure.copyWith(fontSize: 19),
              ),
            ),
            child: Column(
              children: [
                for (final part in parts)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: part.color,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FitText(
                            part.name,
                            maxLines: 2,
                            style: context.text.caption.copyWith(color: colors.ink),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          fmt.percent(part.amount / summary.expense),
                          style: context.text.caption.copyWith(fontFeatures: tabularFigures),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Trend extends ConsumerWidget {
  const _Trend({required this.month});

  final Day month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.financeTrend, style: context.text.heading),
          const SizedBox(height: 20),
          BarChart(
            points: [
              for (var i = 5; i >= 0; i--)
                () {
                  final m = month.addMonths(-i);
                  return ChartPoint(
                    fmt.shortMonth(m),
                    ref.watch(monthSummaryProvider(m)).expense.toDouble(),
                    detail: fmt.monthYear(m),
                  );
                }(),
            ],
            format: (v) => fmt.money(v.round()),
            axisFormat: (v) => fmt.compactMoney(v.round()),
            semanticLabel: l10n.financeTrend,
          ),
        ],
      ),
    );
  }
}
