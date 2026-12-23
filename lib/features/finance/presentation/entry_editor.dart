import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../domain/finance.dart';
import 'amount_field.dart';

Future<void> showEntryEditor(
  BuildContext context, {
  LedgerEntry? entry,
  EntryKind kind = EntryKind.expense,
}) => showVSheet<void>(
  context,
  builder: (context) => EntryEditor(entry: entry, kind: kind),
);

class EntryEditor extends ConsumerStatefulWidget {
  const EntryEditor({super.key, this.entry, this.kind = EntryKind.expense});

  final LedgerEntry? entry;
  final EntryKind kind;

  @override
  ConsumerState<EntryEditor> createState() => _EntryEditorState();
}

class _EntryEditorState extends ConsumerState<EntryEditor> {
  late final _entry = widget.entry;
  late final _amount = TextEditingController(
    text: _entry == null ? '' : ref.read(formatsProvider).amountInput(_entry.amount),
  );
  late final _description = TextEditingController(text: _entry?.description ?? '');
  late EntryKind _kind = _entry?.kind ?? widget.kind;
  late int? _categoryId = _entry?.categoryId;
  late Day _day = _entry?.day ?? ref.read(todayProvider);
  late bool _starred = _entry?.starred ?? false;
  bool _submitted = false;
  bool _saving = false;
  bool _changed = false;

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
    final amount = parseAmount(_amount.text);
    if (amount == null || amount <= 0 || _saving) return;
    _saving = true;
    await ref
        .read(financeRepositoryProvider)
        .saveEntry(
          LedgerDraft(
            id: _entry?.id,
            kind: _kind,
            amount: amount,
            categoryId: _categoryId,
            description: _description.text,
            day: _day,
            starred: _starred,
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final ok = await confirmAction(
      context,
      title: l10n.financeDeleteTitle,
      message: l10n.financeDeleteMessage,
      confirmLabel: l10n.commonDelete,
    );
    if (!ok) return;
    await ref.read(financeRepositoryProvider).deleteEntry(_entry!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = ref.watch(todayProvider);
    final amount = parseAmount(_amount.text);
    final booked = _entry?.subscriptionDue != null;
    final categories = ref.watch(
      categoriesOfProvider(
        _kind == EntryKind.income ? CategoryModule.income : CategoryModule.expense,
      ),
    );

    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _entry == null ? l10n.financeAdd : l10n.financeEdit,
        trailing: _entry == null
            ? null
            : IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _delete),
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (booked)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    VIconView(VIcon.repeat, size: 16, color: context.colors.inkSoft),
                    const SizedBox(width: 8),
                    Text(l10n.financeFromSubscription, style: context.text.caption),
                  ],
                ),
              )
            else ...[
              SegmentedGlass(
                value: _kind,
                onChanged: (k) => _set(() {
                  _kind = k;
                  _categoryId = null;
                }),
                segments: [
                  Segment(EntryKind.expense, l10n.financeExpense),
                  Segment(EntryKind.income, l10n.financeIncome),
                ],
              ),
              const SizedBox(height: 14),
            ],
            AmountField(
              controller: _amount,
              label: l10n.financeFieldAmount,
              autofocus: _entry == null,
              error: _submitted && (amount == null || amount <= 0)
                  ? l10n.financeAmountInvalid
                  : null,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final category in categories)
                  VChip(
                    label: context.categoryName(category),
                    icon: VIcon.parse(category.icon),
                    color: context.colors.hue(category.hue),
                    selected: _categoryId == category.id,
                    onTap: () => _set(
                      () => _categoryId = _categoryId == category.id ? null : category.id,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _description,
              label: l10n.financeFieldDescription,
              hint: l10n.financeFieldDescriptionHint,
              maxLength: 120,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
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
                FormRow(
                  icon: VIcon.star,
                  label: l10n.financeFieldStarred,
                  detail: l10n.financeFieldStarredDetail,
                  trailing: VSwitch(
                    value: _starred,
                    label: l10n.financeFieldStarred,
                    onChanged: (v) => _set(() => _starred = v),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
