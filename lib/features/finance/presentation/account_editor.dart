import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/account.dart';
import 'amount_field.dart';

Future<void> showAccountEditor(BuildContext context, {Account? account}) =>
    showVSheet<void>(context, builder: (context) => AccountEditor(account: account));

class AccountEditor extends ConsumerStatefulWidget {
  const AccountEditor({super.key, this.account});

  final Account? account;

  @override
  ConsumerState<AccountEditor> createState() => _AccountEditorState();
}

class _AccountEditorState extends ConsumerState<AccountEditor> with SaveOnce {
  late final _account = widget.account;
  late final _name = TextEditingController(text: _account?.name ?? '');
  late final _amount = TextEditingController(
    text: switch (_account?.openingBalance ?? 0) {
      0 => '',
      final amount => ref.read(formatsProvider).amountInput(amount.abs()),
    },
  );
  late bool _owed = (_account?.openingBalance ?? 0) < 0;
  late Hue _hue = _account?.hue ?? Hue.tide;
  late VIcon _icon = _account == null ? VIcon.bank : VIcon.parse(_account.icon);
  bool _submitted = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    for (final controller in [_name, _amount]) {
      controller.addListener(() {
        _changed = true;
        if (_submitted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  /// Nothing typed means nothing there.
  int? _opening(BuildContext context) =>
      _amount.text.trim().isEmpty ? 0 : context.fmt.readAmount(_amount.text);

  Future<void> _save() async {
    setState(() => _submitted = true);
    final name = _name.text.trim();
    final opening = _opening(context);
    if (name.isEmpty || opening == null) return;
    await saveOnce(() async {
      await ref
          .read(financeRepositoryProvider)
          .saveAccount(
            AccountDraft(
              id: _account?.id,
              name: name,
              hue: _hue,
              icon: _icon.name,
              openingBalance: _owed ? -opening : opening,
            ),
          );
      if (mounted) Navigator.of(context).pop();
    });
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final deleted = await deleteToTrash(
      context,
      ref,
      title: l10n.accountsDeleteTitle,
      message: l10n.accountsDeleteMessage,
      delete: () => ref.read(financeRepositoryProvider).deleteAccount(_account!.id),
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = context.colors.hue(_hue);
    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _account == null ? l10n.accountsNew : l10n.accountsEdit,
        trailing: _account == null
            ? IconBadge(icon: _icon, color: color)
            : IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _delete),
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VTextField(
              controller: _name,
              label: l10n.categoryName,
              hint: l10n.accountsNameHint,
              maxLength: 40,
              autofocus: _account == null,
              textInputAction: TextInputAction.next,
              error: _submitted && _name.text.trim().isEmpty ? l10n.commonRequired : null,
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.accountsOpening,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedGlass(
                    value: _owed,
                    onChanged: (owed) => _set(() => _owed = owed),
                    segments: [
                      Segment(false, l10n.accountsHas),
                      Segment(true, l10n.accountsOwes),
                    ],
                  ),
                  const SizedBox(height: 10),
                  AmountField(
                    controller: _amount,
                    label: l10n.accountsOpening,
                    error: _submitted && _opening(context) == null
                        ? l10n.financeAmountInvalid
                        : null,
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.accountsOpeningDetail, style: context.text.caption),
                ],
              ),
            ),
            const SizedBox(height: 20),
            FormBlock(
              label: l10n.categoryColor,
              child: GlassPanel(
                shadow: false,
                padding: const EdgeInsets.all(10),
                child: HuePicker(value: _hue, onChanged: (h) => _set(() => _hue = h)),
              ),
            ),
            const SizedBox(height: 20),
            FormBlock(
              label: l10n.categoryIcon,
              child: IconPicker(
                value: _icon,
                color: color,
                onChanged: (i) => _set(() => _icon = i),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
