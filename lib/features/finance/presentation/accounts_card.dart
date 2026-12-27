import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../domain/account.dart';
import 'finance_providers.dart';

/// What lies on the accounts, or an offer to add the first one.
class AccountsCard extends ConsumerWidget {
  const AccountsCard({super.key});

  static const _shown = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final accounts = ref.watch(accountsProvider).value ?? const <Account>[];
    void open() => context.push('/finance/accounts');
    if (accounts.isEmpty) {
      return GlassPanel(
        onTap: open,
        child: Row(
          children: [
            IconBadge(icon: VIcon.bank, color: context.colors.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.accountsTitle, style: context.text.bodyStrong),
                  Text(l10n.accountsEmptyMessage, style: context.text.caption),
                ],
              ),
            ),
          ],
        ),
      );
    }
    final balances = ref.watch(accountBalancesProvider);
    return GlassPanel(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 18, end: 18),
            child: SplitRow(
              start: Text(l10n.accountsTitle, style: context.text.heading),
              end: LinkAction(label: l10n.commonSeeAll, onTap: open),
            ),
          ),
          for (final account in accounts.take(_shown))
            AccountRow(account: account, balance: balances.of(account.id)),
        ],
      ),
    );
  }
}

/// An account with what lies on it. Opens its page.
class AccountRow extends StatelessWidget {
  const AccountRow({super.key, required this.account, required this.balance, this.handle});

  final Account account;
  final int balance;

  /// To drag it to another place, if there is one.
  final Widget? handle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        if (handle != null)
          Padding(padding: const EdgeInsetsDirectional.only(start: 6), child: handle),
        Expanded(
          child: Pressable(
            onTap: () => context.push('/finance/accounts/${account.id}'),
            scale: 0.985,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(handle == null ? 18 : 2, 9, 18, 9),
              child: Row(
                children: [
                  IconBadge(
                    icon: VIcon.parse(account.icon),
                    color: colors.hue(account.hue),
                    size: 38,
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: AmountRow(
                      amount: Text(
                        context.fmt.money(balance),
                        style: context.text.bodyStrong.copyWith(
                          fontFeatures: tabularFigures,
                          color: balance < 0 ? colors.danger : null,
                        ),
                      ),
                      child: FitText.words(
                        account.name,
                        maxLines: 2,
                        style: context.text.bodyStrong,
                      ),
                    ),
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
