import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../domain/finance.dart';
import 'finance_providers.dart';

/// How much came in or went out, with an arrow for the way it took.
class MoneyFlow extends StatelessWidget {
  const MoneyFlow({super.key, required this.kind, required this.amount});

  final EntryKind kind;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final (icon, color, label) = switch (kind) {
      EntryKind.income => (VIcon.arrowDownLeft, colors.success, l10n.financeIncomes),
      EntryKind.expense => (VIcon.arrowUpRight, colors.accent, l10n.financeExpenses),
    };
    return Row(
      children: [
        IconBadge(icon: icon, color: color, size: 36),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FitText(label, style: context.text.caption),
              FitText(
                context.fmt.money(amount),
                style: context.text.bodyStrong.copyWith(fontFeatures: tabularFigures),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
