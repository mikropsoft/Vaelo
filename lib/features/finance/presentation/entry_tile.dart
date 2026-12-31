import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../domain/finance.dart';
import 'entry_editor.dart';
import 'finance_providers.dart';

class EntryTile extends ConsumerWidget {
  const EntryTile({super.key, required this.entry, this.day, this.showsAccount = true});

  final LedgerEntry entry;

  /// Shown under the title when the list is not grouped by day.
  final String? day;

  /// Off where every entry belongs to the same one.
  final bool showsAccount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final lookup = ref.watch(categoryByIdProvider);
    final category = lookup[entry.categoryId];
    final income = entry.kind == EntryKind.income;
    final name = entry.parts.isEmpty
        ? context.categoryName(category)
        : {for (final share in entry.shares) context.categoryName(lookup[share.categoryId])}
              .join(context.fmt.comma);
    final title = entry.description.isEmpty ? name : entry.description;
    final account = showsAccount ? ref.watch(accountByIdProvider)[entry.accountId]?.name : null;
    final detail = [?day, if (entry.description.isNotEmpty) name, ?account].join('  ·  ');

    return Pressable(
      onTap: () => showEntryEditor(context, entry: entry),
      scale: 0.985,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        child: Row(
          children: [
            IconBadge(
              icon: category == null
                  ? (income ? VIcon.arrowDownLeft : VIcon.arrowUpRight)
                  : VIcon.parse(category.icon),
              color: colors.hue(category?.hue ?? Hue.sky),
              size: 40,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: AmountRow(
                amount: Text(
                  context.fmt.money(entry.signedAmount, signed: true),
                  style: context.text.bodyStrong.copyWith(
                    fontFeatures: tabularFigures,
                    color: income ? colors.success : null,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: FitText.words(
                            title,
                            maxLines: 2,
                            style: context.text.bodyStrong,
                          ),
                        ),
                        if (entry.starred) ...[
                          const SizedBox(width: 6),
                          VIconView(
                            VIcon.star,
                            size: 14,
                            color: colors.warning,
                            semanticLabel: context.l10n.financeFieldStarred,
                          ),
                        ],
                        if (entry.photos.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          VIconView(
                            VIcon.photo,
                            size: 14,
                            color: colors.inkFaint,
                            semanticLabel: context.l10n.entryReceipt,
                          ),
                        ],
                        if (entry.subscriptionDue != null) ...[
                          const SizedBox(width: 6),
                          VIconView(
                            VIcon.repeat,
                            size: 14,
                            color: colors.inkFaint,
                            semanticLabel: context.l10n.financeFromSubscription,
                          ),
                        ],
                      ],
                    ),
                    if (detail.isNotEmpty) Text(detail, style: context.text.caption),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
