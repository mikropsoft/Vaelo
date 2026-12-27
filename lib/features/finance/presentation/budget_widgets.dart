import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/progress.dart';
import '../domain/finance_summary.dart';
import '../domain/money_months.dart';
import 'finance_providers.dart';

Color budgetColor(VaeloColors colors, BudgetLevel level) => switch (level) {
  BudgetLevel.calm => colors.success,
  BudgetLevel.close => colors.warning,
  BudgetLevel.over => colors.danger,
};

class BudgetBar extends ConsumerWidget {
  const BudgetBar({super.key, required this.status, required this.name, this.icon});

  final BudgetStatus status;
  final String name;
  final VIcon? icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final over = status.level == BudgetLevel.over;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SplitRow(
          lineGap: 2,
          start: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                VIconView(icon!, size: 17, color: colors.inkSoft),
                const SizedBox(width: 8),
              ],
              Flexible(child: FitText.words(name, maxLines: 2, style: context.text.label)),
            ],
          ),
          end: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (status.level != BudgetLevel.calm) ...[
                VIconView(VIcon.alert, size: 14, color: budgetColor(colors, status.level)),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  over
                      ? l10n.financeBudgetOver(fmt.money(-status.remaining))
                      : l10n.financeBudgetLeft(fmt.money(status.remaining)),
                  style: context.text.caption.copyWith(
                    fontFeatures: tabularFigures,
                    color: over ? colors.danger : null,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ProgressBar(
          value: status.ratio,
          color: budgetColor(colors, status.level),
          semanticLabel: l10n.financeBudgetSpent(
            fmt.money(status.spent),
            fmt.money(status.limit),
          ),
        ),
        if (status.carried > 0)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              ref.watch(moneyMonthsProvider).carryOver == CarryOver.all
                  ? l10n.financeBudgetSaved(fmt.money(status.carried))
                  : l10n.financeBudgetCarried(fmt.money(status.carried)),
              style: context.text.caption,
            ),
          ),
      ],
    );
  }
}

class CategoryBudgetBar extends ConsumerWidget {
  const CategoryBudgetBar({super.key, required this.status});

  final BudgetStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref.watch(categoryByIdProvider)[status.budget.categoryId];
    return BudgetBar(
      status: status,
      name: context.categoryName(category),
      icon: category == null ? null : VIcon.parse(category.icon),
    );
  }
}

/// One pane per budget that is used up or about to be.
class BudgetWarnings extends ConsumerWidget {
  const BudgetWarnings({super.key, required this.statuses});

  final List<BudgetStatus> statuses;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final lookup = ref.watch(categoryByIdProvider);
    return Column(
      children: [
        for (final status in statuses)
          if (status.level != BudgetLevel.calm)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: GlassPanel(
                tint: budgetColor(context.colors, status.level),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                child: Row(
                  children: [
                    VIconView(
                      VIcon.alert,
                      size: 21,
                      color: budgetColor(context.colors, status.level),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(() {
                        final name = status.budget.categoryId == null
                            ? l10n.financeOverallBudget
                            : context.categoryName(lookup[status.budget.categoryId]);
                        final amount = fmt.money(status.remaining.abs());
                        return status.level == BudgetLevel.over
                            ? l10n.financeBudgetWarning(name, amount)
                            : l10n.financeBudgetClose(name, amount);
                      }(), style: context.text.label.copyWith(fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
