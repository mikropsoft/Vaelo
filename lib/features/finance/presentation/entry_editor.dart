import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/photo.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/photos.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/finance.dart';
import 'account_field.dart';
import 'amount_field.dart';
import 'entry_parts.dart';
import 'finance_providers.dart';
import 'subscription_editor.dart';

Future<void> showEntryEditor(
  BuildContext context, {
  LedgerEntry? entry,
  LedgerDraft? template,
  EntryKind kind = EntryKind.expense,
  int? accountId,
}) => showVSheet<void>(
  context,
  builder: (context) =>
      EntryEditor(entry: entry, template: template, kind: kind, accountId: accountId),
);

class EntryEditor extends ConsumerStatefulWidget {
  const EntryEditor({
    super.key,
    this.entry,
    this.template,
    this.kind = EntryKind.expense,
    this.accountId,
  });

  final LedgerEntry? entry;

  /// What a new entry starts with.
  final LedgerDraft? template;
  final EntryKind kind;

  /// The account of a new entry, or null for the one that is used the most.
  final int? accountId;

  @override
  ConsumerState<EntryEditor> createState() => _EntryEditorState();
}

class _EntryEditorState extends ConsumerState<EntryEditor> with SaveOnce {
  late final _entry = widget.entry;
  late final _template = widget.template;
  late final _amount = TextEditingController(
    text: switch (_entry?.amount ?? _template?.amount) {
      null || 0 => '',
      final amount => ref.read(formatsProvider).amountInput(amount),
    },
  );
  late final _description = TextEditingController(
    text: _entry?.description ?? _template?.description ?? '',
  );
  late EntryKind _kind = _entry?.kind ?? _template?.kind ?? widget.kind;
  late int? _categoryId = _entry?.categoryId ?? _template?.categoryId;
  late int? _accountId = _entry != null
      ? _entry.accountId
      : _template != null
      ? _template.accountId
      : widget.accountId ?? ref.read(usualAccountProvider);
  late Day _day = _entry?.day ?? _template?.day ?? ref.read(todayProvider);
  late bool _starred = _entry?.starred ?? false;
  late List<PartDraft> _parts = [
    if (_entry != null)
      for (final part in _entry.parts) (categoryId: part.categoryId, amount: part.amount)
    else
      ...?_template?.parts,
  ];
  late List<Photo> _photos = [...?_entry?.photos];
  bool _submitted = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    for (final controller in [_amount, _description]) {
      controller.addListener(() {
        _changed = true;
        if (_submitted || controller == _amount) setState(() {});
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
    if (amount == null || amount <= 0 || _leftOf(amount) < 0) return;
    await saveOnce(() => _store(amount));
  }

  /// What of [amount] stays with the category of the entry itself.
  int _leftOf(int amount) => _parts.fold(amount, (left, part) => left - part.amount);

  Future<void> _addPhotos() async {
    final added = await takePhotos(
      context,
      ref,
      has: _photos.length,
      most: LedgerEntry.maxPhotos,
    );
    if (added.isEmpty || !mounted) return;
    _set(() => _photos = [..._photos, ...added.map(FreshPhoto.new)]);
  }

  Future<void> _openPhoto(int index) async {
    final unwanted = await showPhotos(context, _photos, index);
    if (unwanted == null || !mounted) return;
    _set(() => _photos = [..._photos.where((photo) => photo != unwanted)]);
  }

  Future<void> _store(int amount) async {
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
            accountId: _accountId,
            parts: _parts,
            newPhotos: [for (final photo in _photos.whereType<FreshPhoto>()) photo.draft],
            droppedPhotos: {
              for (final photo in _entry?.photos ?? const <EntryPhoto>[])
                if (!_photos.contains(photo)) photo.id,
            },
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final deleted = await deleteToTrash(
      context,
      ref,
      title: l10n.financeDeleteTitle,
      message: l10n.financeDeleteMessage,
      delete: () => ref.read(financeRepositoryProvider).deleteEntry(_entry!.id),
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  /// What the form says, as the start of something else.
  LedgerDraft _copy(Day day) => LedgerDraft(
    kind: _kind,
    amount: context.fmt.readAmount(_amount.text) ?? 0,
    categoryId: _categoryId,
    description: _description.text,
    day: day,
    accountId: _accountId,
    parts: _parts,
  );

  /// Continues as something that books itself on every due day.
  void _repeat() {
    final navigator = Navigator.of(context);
    final template = _copy(_day);
    navigator.pop();
    showSubscriptionEditor(navigator.context, template: template);
  }

  /// Continues with a new entry of today that is like this one.
  void _duplicate() {
    final navigator = Navigator.of(context);
    final template = _copy(ref.read(todayProvider));
    navigator.pop();
    showEntryEditor(navigator.context, template: template);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = ref.watch(todayProvider);
    final amount = context.fmt.readAmount(_amount.text);
    final booked = _entry?.subscriptionDue != null;
    final module = _kind == EntryKind.income ? CategoryModule.income : CategoryModule.expense;

    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _entry == null ? l10n.financeAdd : l10n.financeEdit,
        trailing: _entry == null
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconOrb(
                    icon: VIcon.copy,
                    label: l10n.tasksDuplicate,
                    size: 42,
                    onTap: _duplicate,
                  ),
                  const SizedBox(width: 6),
                  IconOrb(
                    icon: VIcon.trash,
                    label: l10n.commonDelete,
                    size: 42,
                    onTap: _delete,
                  ),
                ],
              ),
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
                    Text(
                      _kind == EntryKind.income
                          ? l10n.subsIncome
                          : l10n.financeFromSubscription,
                      style: context.text.caption,
                    ),
                  ],
                ),
              )
            else ...[
              SegmentedGlass(
                value: _kind,
                onChanged: (k) => _set(() {
                  _kind = k;
                  _categoryId = null;
                  _parts = const [];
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
              autofocus: _entry == null && _template == null,
              error: _submitted && (amount == null || amount <= 0)
                  ? l10n.financeAmountInvalid
                  : null,
            ),
            const SizedBox(height: 16),
            CategoryChips(
              module: module,
              categoryId: _categoryId,
              onChanged: (id) => _set(() => _categoryId = id),
            ),
            if (amount != null && amount > 0 || _parts.isNotEmpty) ...[
              const SizedBox(height: 14),
              EntryPartsField(
                module: module,
                parts: _parts,
                left: _leftOf(amount ?? 0),
                onChanged: (parts) => _set(() => _parts = parts),
              ),
            ],
            const SizedBox(height: 18),
            VTextField(
              controller: _description,
              label: l10n.financeFieldDescription,
              hint: l10n.financeFieldDescriptionHint,
              maxLength: 120,
              textInputAction: TextInputAction.done,
            ),
            if (_photos.isNotEmpty) ...[
              const SizedBox(height: 18),
              PhotoRail(photos: _photos, onOpen: _openPhoto),
            ],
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
                if (ref.watch(accountsProvider).value?.isNotEmpty ?? false)
                  AccountField(
                    accountId: _accountId,
                    onChanged: (id) => _set(() => _accountId = id),
                  ),
                if (_entry == null)
                  FormRow(
                    icon: VIcon.repeat,
                    label: l10n.tasksFieldRepeat,
                    value: l10n.tasksRepeatNever,
                    onTap: _repeat,
                  ),
                FormRow(
                  icon: VIcon.photo,
                  label: l10n.entryReceipt,
                  value: _photos.isEmpty ? l10n.commonAdd : context.fmt.number(_photos.length),
                  onTap: _addPhotos,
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
