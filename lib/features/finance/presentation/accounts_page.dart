import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/sortable_column.dart';
import '../../../core/widgets/states.dart';
import '../domain/account.dart';
import 'account_editor.dart';
import 'accounts_card.dart';
import 'finance_providers.dart';
import 'transfer_editor.dart';
import 'transfer_tile.dart';

class AccountsPage extends ConsumerStatefulWidget {
  const AccountsPage({super.key});

  @override
  ConsumerState<AccountsPage> createState() => _AccountsPageState();
}

class _AccountsPageState extends ConsumerState<AccountsPage> {
  /// The order while a drag is being saved, so that no row jumps back.
  List<Account>? _moved;

  void _move(List<Account> accounts, int from, int to) {
    setState(() {
      _moved = accounts;
      accounts.insert(to, accounts.removeAt(from));
    });
    ref.read(financeRepositoryProvider).reorderAccounts([for (final a in accounts) a.id]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stored = ref.watch(accountsProvider);
    ref.listen(accountsProvider, (_, _) => _moved = null);
    final accounts = _moved ?? [...?stored.value];
    final balances = ref.watch(accountBalancesProvider);
    final transfers = ref.watch(transfersProvider).value ?? const <Transfer>[];
    final today = ref.watch(todayProvider);

    return VPage(
      title: l10n.accountsTitle,
      actions: [
        if (accounts.length > 1)
          IconOrb(
            icon: VIcon.transfer,
            label: l10n.transferNew,
            onTap: () => showTransferEditor(context),
          ),
        IconOrb(
          icon: VIcon.plus,
          label: l10n.accountsNew,
          onTap: () => showAccountEditor(context),
        ),
      ],
      slivers: [
        if (accounts.isEmpty)
          PageBox(
            top: 14,
            child: AsyncBody(
              value: stored,
              onRetry: () => ref.invalidate(accountsProvider),
              builder: (_, _) => EmptyState(
                icon: VIcon.bank,
                title: l10n.accountsEmptyTitle,
                message: l10n.accountsEmptyMessage,
                actionLabel: l10n.accountsNew,
                onAction: () => showAccountEditor(context),
              ),
            ),
          )
        else ...[
          PageBox(
            top: 6,
            child: Entrance(
              child: GlassPanel(
                strong: true,
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.accountsTotal, style: context.text.labelSoft),
                    const SizedBox(height: 6),
                    FitText(
                      context.fmt.money(balances.total),
                      style: context.text.hero.copyWith(fontFeatures: tabularFigures),
                    ),
                  ],
                ),
              ),
            ),
          ),
          PageBox(
            top: 14,
            child: Entrance(
              index: 1,
              child: GlassPanel(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: SortableColumn(
                  items: accounts,
                  onMove: (from, to) => _move(accounts, from, to),
                  itemBuilder: (context, i, handle) => AccountRow(
                    account: accounts[i],
                    balance: balances.of(accounts[i].id),
                    handle: accounts.length > 1 ? handle : null,
                  ),
                ),
              ),
            ),
          ),
          if (transfers.isNotEmpty) ...[
            PageBox(child: SectionHeader(title: l10n.transfersTitle)),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
              sliver: DecoratedSliver(
                decoration: BoxDecoration(
                  color: context.colors.glass,
                  borderRadius: BorderRadius.circular(Corner.panel),
                ),
                sliver: SliverList.builder(
                  itemCount: transfers.length,
                  itemBuilder: (context, i) => TransferTile(
                    transfer: transfers[i],
                    day: context.fmt.relative(transfers[i].day, today),
                  ),
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
