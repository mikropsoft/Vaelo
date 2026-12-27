import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../domain/account.dart';
import 'finance_providers.dart';
import 'transfer_editor.dart';

class TransferTile extends ConsumerWidget {
  const TransferTile({super.key, required this.transfer, this.day, this.seenFrom});

  final Transfer transfer;

  /// Shown under the title when the list is not grouped by day.
  final String? day;

  /// The account whose page this is on. The amount has a sign there.
  final int? seenFrom;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final accounts = ref.watch(accountByIdProvider);
    String name(int? id) => accounts[id]?.name ?? l10n.accountsGone;
    final arrives = transfer.toId == seenFrom;
    final way = seenFrom == null
        ? l10n.transferWay(name(transfer.fromId), name(transfer.toId))
        : arrives
        ? l10n.transferFromName(name(transfer.fromId))
        : l10n.transferToName(name(transfer.toId));
    final text = transfer.description;
    final detail = [?day, if (text.isNotEmpty) way].join('  ·  ');
    return Pressable(
      onTap: () => showTransferEditor(context, transfer: transfer),
      scale: 0.985,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        child: Row(
          children: [
            IconBadge(icon: VIcon.transfer, color: context.colors.aura.end, size: 40),
            const SizedBox(width: 13),
            Expanded(
              child: AmountRow(
                amount: Text(
                  seenFrom == null
                      ? context.fmt.money(transfer.amount)
                      : context.fmt.money(
                          arrives ? transfer.amount : -transfer.amount,
                          signed: true,
                        ),
                  style: context.text.bodyStrong.copyWith(fontFeatures: tabularFigures),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FitText.words(
                      text.isEmpty ? way : text,
                      maxLines: 2,
                      style: context.text.bodyStrong,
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
