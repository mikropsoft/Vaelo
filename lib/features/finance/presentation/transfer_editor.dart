import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/account.dart';
import 'account_field.dart';
import 'amount_field.dart';
import 'finance_providers.dart';

/// Edits [transfer], or moves money from the account [fromId].
Future<void> showTransferEditor(BuildContext context, {Transfer? transfer, int? fromId}) =>
    showVSheet<void>(
      context,
      builder: (context) => TransferEditor(transfer: transfer, fromId: fromId),
    );

class TransferEditor extends ConsumerStatefulWidget {
  const TransferEditor({super.key, this.transfer, this.fromId});

  final Transfer? transfer;
  final int? fromId;

  @override
  ConsumerState<TransferEditor> createState() => _TransferEditorState();
}

class _TransferEditorState extends ConsumerState<TransferEditor> with SaveOnce {
  late final _transfer = widget.transfer;
  late final _amount = TextEditingController(
    text: _transfer == null ? '' : ref.read(formatsProvider).amountInput(_transfer.amount),
  );
  late final _description = TextEditingController(text: _transfer?.description ?? '');
  late int? _fromId = _transfer == null
      ? widget.fromId ?? ref.read(usualAccountProvider)
      : _transfer.fromId;
  late int? _toId = _transfer == null ? _firstBut(_fromId) : _transfer.toId;
  late Day _day = _transfer?.day ?? ref.read(todayProvider);
  bool _submitted = false;
  bool _changed = false;

  int? _firstBut(int? id) => (ref.read(accountsProvider).value ?? const <Account>[])
      .where((account) => account.id != id)
      .firstOrNull
      ?.id;

  /// Two different accounts, of which one may be gone by now.
  bool get _makesSense => _fromId != _toId;

  @override
  void initState() {
    super.initState();
    for (final controller in [_amount, _description]) {
      controller.addListener(() {
        _changed = true;
        if (_submitted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    super.dispose();
  }

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  Future<void> _save() async {
    setState(() => _submitted = true);
    final amount = context.fmt.readAmount(_amount.text);
    if (amount == null || amount <= 0 || !_makesSense) return;
    await saveOnce(() async {
      await ref
          .read(financeRepositoryProvider)
          .saveTransfer(
            TransferDraft(
              id: _transfer?.id,
              fromId: _fromId,
              toId: _toId,
              amount: amount,
              day: _day,
              description: _description.text,
            ),
          );
      if (mounted) Navigator.of(context).pop();
    });
  }

  Future<void> _delete() async {
    final deleted = await deleteToTrash(
      context,
      ref,
      title: context.l10n.transferDeleteTitle,
      delete: () => ref.read(financeRepositoryProvider).deleteTransfer(_transfer!.id),
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = ref.watch(todayProvider);
    final amount = context.fmt.readAmount(_amount.text);
    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _transfer == null ? l10n.transferNew : l10n.transferEdit,
        trailing: _transfer == null
            ? null
            : IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _delete),
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AmountField(
              controller: _amount,
              label: l10n.financeFieldAmount,
              autofocus: _transfer == null,
              error: _submitted && (amount == null || amount <= 0)
                  ? l10n.financeAmountInvalid
                  : null,
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                AccountField(
                  label: l10n.transferFrom,
                  accountId: _fromId,
                  required: true,
                  onChanged: (id) => _set(() => _fromId = id),
                ),
                AccountField(
                  label: l10n.transferTo,
                  accountId: _toId,
                  required: true,
                  onChanged: (id) => _set(() => _toId = id),
                ),
                FormRow(
                  icon: VIcon.calendar,
                  label: l10n.financeFieldDay,
                  value: context.fmt.relative(_day, today),
                  onTap: () async {
                    final picked = await pickDay(
                      context,
                      today: today,
                      initial: _day,
                      last: today,
                    );
                    if (picked?.value case final day?) _set(() => _day = day);
                  },
                ),
              ],
            ),
            if (_submitted && !_makesSense)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 6, top: 6),
                child: Text(
                  l10n.transferSame,
                  style: context.text.caption.copyWith(color: context.colors.danger),
                ),
              ),
            const SizedBox(height: 18),
            VTextField(
              controller: _description,
              label: l10n.financeFieldDescription,
              hint: l10n.financeFieldDescriptionHint,
              maxLength: 120,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 14),
            Text(l10n.transferNote, style: context.text.caption),
          ],
        ),
      ),
    );
  }
}
