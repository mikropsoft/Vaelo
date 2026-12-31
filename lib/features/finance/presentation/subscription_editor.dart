import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/reminder_field.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';
import '../../tasks/presentation/recurrence_sheet.dart';
import '../../tasks/presentation/task_labels.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/finance.dart';
import 'account_field.dart';
import 'amount_field.dart';
import 'finance_providers.dart';
import 'subscriptions_page.dart';

/// Edits [subscription], or creates one that starts out like [template].
Future<void> showSubscriptionEditor(
  BuildContext context, {
  Subscription? subscription,
  LedgerDraft? template,
}) => showVSheet<void>(
  context,
  builder: (context) => SubscriptionEditor(subscription: subscription, template: template),
);

class SubscriptionEditor extends ConsumerStatefulWidget {
  const SubscriptionEditor({super.key, this.subscription, this.template});

  final Subscription? subscription;
  final LedgerDraft? template;

  @override
  ConsumerState<SubscriptionEditor> createState() => _SubscriptionEditorState();
}

class _SubscriptionEditorState extends ConsumerState<SubscriptionEditor> with SaveOnce {
  late final _sub = widget.subscription;
  late final _template = widget.template;
  late final _name = TextEditingController(text: _sub?.name ?? _template?.description ?? '');
  late final _amount = TextEditingController(
    text: switch (_sub?.amount ?? _template?.amount ?? 0) {
      0 => '',
      final amount => ref.read(formatsProvider).amountInput(amount),
    },
  );
  late EntryKind _kind = _sub?.kind ?? _template?.kind ?? EntryKind.expense;
  late final _note = TextEditingController(text: _sub?.note ?? '');
  late BillingCycle _cycle = _sub?.cycle ?? BillingCycle.monthly;
  late int _interval = _sub?.interval ?? 1;
  late RepeatEnd _end = (until: _sub?.untilDay, times: null);
  late int? _categoryId = _sub == null
      ? _template?.categoryId ?? _defaultCategory()
      : _sub.categoryId;
  late int? _accountId = _sub == null
      ? _template?.accountId ?? ref.read(usualAccountProvider)
      : _sub.accountId;
  late Hue _hue = _sub?.hue ?? Hue.iris;
  late Day _start = _sub?.startDay ?? _template?.day ?? ref.read(todayProvider);
  late int? _reminderDays = _sub?.reminderDays;
  bool _submitted = false;
  bool _changed = false;

  bool get _income => _kind == EntryKind.income;

  int? _defaultCategory() => (ref.read(categoriesProvider).value ?? const <Category>[])
      .where((c) => c.presetKey == (_income ? 'salary' : 'subscriptions'))
      .firstOrNull
      ?.id;

  @override
  void initState() {
    super.initState();
    for (final controller in [_name, _amount, _note]) {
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
    _note.dispose();
    super.dispose();
  }

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  Future<void> _save() async {
    setState(() => _submitted = true);
    final amount = context.fmt.readAmount(_amount.text);
    if (_name.text.trim().isEmpty || amount == null || amount <= 0) return;
    await saveOnce(() => _store(amount));
  }

  Future<void> _store(int amount) async {
    await ref
        .read(financeRepositoryProvider)
        .saveSubscription(
          SubscriptionDraft(
            id: _sub?.id,
            name: _name.text,
            amount: amount,
            kind: _kind,
            cycle: _cycle,
            interval: _interval,
            untilDay: switch (_end) {
              (until: _, times: final times?) => RenewalCalendar(
                startDay: _start,
                cycle: _cycle,
                interval: _interval,
              ).ending(times).untilDay,
              (:final until, times: _) => until,
            },
            categoryId: _categoryId,
            hue: _hue,
            startDay: _start,
            reminderDays: _reminderDays,
            accountId: _accountId,
            note: _note.text,
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _togglePause() async {
    final l10n = context.l10n;
    final paused = _sub!.paused;
    await ref.read(financeRepositoryProvider).setSubscriptionPaused(_sub.id, paused: !paused);
    if (!mounted) return;
    Navigator.of(context).pop();
    Toasts.show(
      context,
      paused ? l10n.subsResumedToast : l10n.subsPausedToast,
      icon: paused ? VIcon.play : VIcon.pause,
    );
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final deleted = await deleteToTrash(
      context,
      ref,
      title: _income ? l10n.subsIncomeDeleteTitle : l10n.subsDeleteTitle,
      message: l10n.subsDeleteMessage,
      delete: () => ref.read(financeRepositoryProvider).deleteSubscription(_sub!.id),
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  String _reminderText(AppLocalizations l10n, int? days) => switch (days) {
    null => l10n.reminderNone,
    0 => l10n.subsReminderDay,
    _ => l10n.reminderDaysBefore(days),
  };

  Future<void> _pickEnd() async {
    final today = ref.read(todayProvider);
    final picked = await pickRepeatEnd(context, initial: _end, today: today, first: _start);
    if (picked != null) _set(() => _end = picked);
  }

  Future<void> _pickReminder() async {
    final l10n = context.l10n;
    final picked = await pickOption<int?>(
      context,
      title: l10n.reminderField,
      selected: _reminderDays,
      options: [
        for (final days in const [null, 0, 1, 2, 3, 7, 14])
          PickOption(days, _reminderText(l10n, days)),
      ],
    );
    if (picked == null || !mounted) return;
    if (picked.value != null && !await ensureNotifications(context, ref)) return;
    _set(() => _reminderDays = picked.value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final amount = context.fmt.readAmount(_amount.text);
    final today = ref.watch(todayProvider);
    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: switch ((_sub == null, _income)) {
          (true, false) => l10n.subsNew,
          (false, false) => l10n.subsEdit,
          (true, true) => l10n.subsIncomeNew,
          (false, true) => l10n.subsIncomeEdit,
        },
        trailing: _sub == null
            ? null
            : IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _delete),
        footer: Row(
          children: [
            if (_sub != null) ...[
              Expanded(
                child: VButton(
                  label: _sub.paused ? l10n.subsResume : l10n.subsPause,
                  icon: _sub.paused ? VIcon.play : VIcon.pause,
                  kind: ButtonKind.glass,
                  expand: true,
                  onTap: _togglePause,
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: VButton(label: l10n.commonSave, expand: true, onTap: _save),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_sub == null) ...[
              SegmentedGlass(
                value: _kind,
                onChanged: (kind) => _set(() {
                  _kind = kind;
                  _categoryId = _defaultCategory();
                }),
                segments: [
                  Segment(EntryKind.expense, l10n.financeExpense),
                  Segment(EntryKind.income, l10n.financeIncome),
                ],
              ),
              const SizedBox(height: 16),
            ],
            VTextField(
              controller: _name,
              label: l10n.subsFieldName,
              hint: _income ? null : l10n.subsFieldNameHint,
              maxLength: 60,
              autofocus: _sub == null,
              textInputAction: TextInputAction.next,
              error: _submitted && _name.text.trim().isEmpty ? l10n.commonRequired : null,
            ),
            const SizedBox(height: 16),
            AmountField(
              controller: _amount,
              label: l10n.financeFieldAmount,
              error: _submitted && (amount == null || amount <= 0)
                  ? l10n.financeAmountInvalid
                  : null,
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.subsFieldCycle,
              child: SegmentedGlass(
                value: _cycle,
                onChanged: (c) => _set(() => _cycle = c),
                segments: [
                  Segment(BillingCycle.weekly, l10n.subsWeekly),
                  Segment(BillingCycle.monthly, l10n.subsMonthly),
                  Segment(BillingCycle.quarterly, l10n.subsQuarterly),
                  Segment(BillingCycle.yearly, l10n.subsYearly),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                FormRow(
                  icon: VIcon.repeat,
                  label: cycleLabel(l10n, _cycle, _interval),
                  trailing: VStepper(
                    value: _interval,
                    max: 24,
                    decreaseLabel: l10n.commonDecrease,
                    increaseLabel: l10n.commonIncrease,
                    format: context.fmt.number,
                    onChanged: (v) => _set(() => _interval = v),
                  ),
                ),
                FormRow(
                  icon: VIcon.calendar,
                  label: l10n.subsFieldStart,
                  detail: _start.isBefore(today) ? l10n.subsFieldStartDetail : null,
                  value: context.fmt.date(_start),
                  onTap: () async {
                    final picked = await pickDay(context, today: today, initial: _start);
                    if (picked?.value case final day?) _set(() => _start = day);
                  },
                ),
                FormRow(
                  icon: VIcon.flag,
                  label: l10n.calendarFieldUntil,
                  value: repeatEndLabel(context.fmt, until: _end.until, times: _end.times),
                  onTap: _pickEnd,
                ),
                CategoryField(
                  module: _income ? CategoryModule.income : CategoryModule.expense,
                  categoryId: _categoryId,
                  onChanged: (id) => _set(() => _categoryId = id),
                ),
                if (ref.watch(accountsProvider).value?.isNotEmpty ?? false)
                  AccountField(
                    accountId: _accountId,
                    onChanged: (id) => _set(() => _accountId = id),
                  ),
                FormRow(
                  icon: VIcon.bell,
                  label: l10n.reminderField,
                  value: _reminderText(l10n, _reminderDays),
                  onTap: _pickReminder,
                ),
              ],
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _note,
              label: l10n.subsFieldNote,
              hint: l10n.subsFieldNoteHint,
              minLines: 2,
              maxLines: 5,
              maxLength: 500,
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.habitsFieldColor,
              child: GlassPanel(
                shadow: false,
                padding: const EdgeInsets.all(10),
                child: HuePicker(value: _hue, onChanged: (h) => _set(() => _hue = h)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
