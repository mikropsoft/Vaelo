import 'package:flutter/widgets.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import 'finance_providers.dart';

/// What a subscription costs and how often, for the end of an [AmountRow].
class PriceLabel extends StatelessWidget {
  const PriceLabel({super.key, required this.amount, required this.per});

  final int amount;
  final String per;

  @override
  Widget build(BuildContext context) {
    final price = Text(
      context.fmt.money(amount),
      style: context.text.bodyStrong.copyWith(fontFeatures: tabularFigures),
    );
    final cycle = Text(per, style: context.text.caption);
    if (AmountRow.isBelow(context)) return Wrap(spacing: 6, children: [price, cycle]);
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [price, cycle]);
  }
}
