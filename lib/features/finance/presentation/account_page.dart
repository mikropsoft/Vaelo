import 'package:collection/collection.dart';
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
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../domain/account.dart';
import '../domain/finance.dart';
import 'account_editor.dart';
import 'entry_editor.dart';
import 'entry_tile.dart';
import 'finance_providers.dart';
import 'transfer_editor.dart';
import 'transfer_tile.dart';

/// One account and everything that has happened on it.
class AccountPage extends ConsumerWidget {
  const AccountPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final accounts = ref.watch(accountsProvider);
    final account = ref.watch(accountByIdProvider)[id];
    if (account == null) {
      return VPage(
        title: l10n.accountsField,
        slivers: [
          PageBox(
            child: accounts.hasValue
                ? EmptyState(
                    icon: VIcon.bank,
                    title: l10n.commonMissingTitle,
                    message: l10n.commonMissingMessage,
                  )
                : const LoadingState(),
          ),
        ],
      );
    }

    final today = ref.watch(todayProvider);
    final rows = <Day, List<Widget>>{};
    for (final entry in ref.watch(entriesProvider).value ?? const <LedgerEntry>[]) {
      if (entry.accountId != id) continue;
      rows.putIfAbsent(entry.day, () => []).add(EntryTile(entry: entry, showsAccount: false));
    }
    for (final transfer in ref.watch(transfersProvider).value ?? const <Transfer>[]) {
      if (transfer.fromId != id && transfer.toId != id) continue;
      rows
          .putIfAbsent(transfer.day, () => [])
          .insert(0, TransferTile(transfer: transfer, seenFrom: id));
    }
    final days = rows.entries.sorted((a, b) => b.key.compareTo(a.key));
    final gutter = pageGutter(context);

    return VPage(
      title: account.name,
      actions: [
        if (accounts.value!.length > 1)
          IconOrb(
            icon: VIcon.transfer,
            label: l10n.transferNew,
            onTap: () => showTransferEditor(context, fromId: id),
          ),
        IconOrb(
          icon: VIcon.pen,
          label: l10n.commonEdit,
          onTap: () => showAccountEditor(context, account: account),
        ),
        IconOrb(
          icon: VIcon.plus,
          label: l10n.financeAdd,
          onTap: () => showEntryEditor(context, accountId: id),
        ),
      ],
      slivers: [
        PageBox(
          top: 6,
          child: Entrance(
            child: GlassPanel(
              strong: true,
              tint: context.colors.hue(account.hue),
              padding: const EdgeInsets.all(22),
              child: Row(
                children: [
                  IconBadge(
                    icon: VIcon.parse(account.icon),
                    color: context.colors.hue(account.hue),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(l10n.accountsBalance, style: context.text.labelSoft),
                        FitText(
                          fmt.money(ref.watch(accountBalancesProvider).of(id)),
                          style: context.text.hero.copyWith(
                            fontSize: 34,
                            fontFeatures: tabularFigures,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (days.isEmpty)
          PageBox(
            top: 14,
            child: EmptyState(
              icon: VIcon.wallet,
              title: l10n.financeEmptyTitle,
              message: l10n.accountsNoMoves,
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(gutter, 20, gutter, 0),
            sliver: SliverList.builder(
              itemCount: days.length,
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                      child: Text(
                        fmt.relative(days[i].key, today),
                        style: context.text.labelSoft,
                      ),
                    ),
                    GlassPanel(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Column(children: days[i].value),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
