import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/pickers.dart';
import '../domain/account.dart';
import 'finance_providers.dart';

/// Picks one of the accounts.
class AccountField extends ConsumerWidget {
  const AccountField({
    super.key,
    required this.accountId,
    required this.onChanged,
    this.label,
    this.required = false,
  });

  final int? accountId;
  final ValueChanged<int?> onChanged;
  final String? label;

  /// Whether "no account" is no answer.
  final bool required;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final account = ref.watch(accountByIdProvider)[accountId];
    final title = label ?? l10n.accountsField;
    return FormRow(
      icon: account == null ? VIcon.wallet : VIcon.parse(account.icon),
      iconColor: account == null ? null : context.colors.hueInk(account.hue),
      label: title,
      value: account?.name ?? l10n.accountsNone,
      onTap: () async {
        const none = -1;
        final picked = await pickOption<int>(
          context,
          title: title,
          selected: accountId ?? none,
          options: [
            if (!required) PickOption(none, l10n.accountsNone, icon: VIcon.close),
            for (final account in ref.read(accountsProvider).value ?? const <Account>[])
              PickOption(
                account.id,
                account.name,
                icon: VIcon.parse(account.icon),
                color: context.colors.hueInk(account.hue),
              ),
          ],
        );
        if (picked != null) onChanged(picked.value == none ? null : picked.value);
      },
    );
  }
}
