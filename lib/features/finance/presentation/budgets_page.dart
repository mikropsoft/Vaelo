import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../categories/domain/category.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/finance.dart';
import '../domain/money_months.dart';
import 'amount_field.dart';
import 'finance_providers.dart';

class BudgetsPage extends ConsumerWidget {
  const BudgetsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final amounts = {
      for (final budget in ref.watch(budgetsProvider).value ?? const <Budget>[])
        budget.categoryId: budget.amount,
    };
    final months = ref.watch(moneyMonthsProvider);
    String valueOf(int? id) =>
        amounts[id] == null ? l10n.financeNoLimit : context.fmt.money(amounts[id]!);

    return VPage(
      title: l10n.financeBudgets,
      slivers: [
        PageBox(top: 4, child: Text(l10n.financeBudgetsIntro, style: context.text.bodySoft)),
        PageBox(
          top: 18,
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.wallet,
                iconColor: context.colors.accent,
                label: l10n.financeOverallBudget,
                value: valueOf(null),
                onTap: () => _edit(context, null, l10n.financeOverallBudget, amounts[null]),
              ),
              FormRow(
                icon: VIcon.calendar,
                label: l10n.financeMonthStart,
                detail: l10n.financeMonthStartDetail,
                value: _startLabel(context.fmt, months.startDay),
                onTap: () => _pickStart(context, ref, months),
              ),
              FormRow(
                icon: VIcon.repeat,
                label: l10n.financeCarryOver,
                detail: l10n.financeCarryOverDetail,
                value: _carryLabel(l10n, months.carryOver),
                onTap: () => _pickCarryOver(context, ref, months),
              ),
            ],
          ),
        ),
        PageBox(
          top: 16,
          child: FormGroup(
            children: [
              for (final category in ref.watch(categoriesOfProvider(CategoryModule.expense)))
                FormRow(
                  icon: VIcon.parse(category.icon),
                  iconColor: context.colors.hue(category.hue),
                  label: context.categoryName(category),
                  value: valueOf(category.id),
                  onTap: () => _edit(
                    context,
                    category.id,
                    context.categoryName(category),
                    amounts[category.id],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  static String _startLabel(Formats fmt, int day) =>
      fmt.sentence(fmt.l10n.tasksRepeatMonthDay(fmt.number(day)));

  static String _carryLabel(AppLocalizations l10n, CarryOver carryOver) => switch (carryOver) {
    CarryOver.off => l10n.commonOff,
    CarryOver.last => l10n.financeCarryLast,
    CarryOver.all => l10n.financeCarryAll,
  };

  /// Whatever is chosen begins with what the last month has left over.
  Future<void> _pickCarryOver(BuildContext context, WidgetRef ref, MoneyMonths months) async {
    final l10n = context.l10n;
    final picked = await pickOption<CarryOver>(
      context,
      title: l10n.financeCarryOver,
      selected: months.carryOver,
      options: [for (final way in CarryOver.values) PickOption(way, _carryLabel(l10n, way))],
    );
    final way = picked?.value;
    if (way == null || way == months.carryOver) return;
    if (months.carryOver == CarryOver.off) {
      final last = months.of(ref.read(moneyMonthProvider).addMonths(-1));
      await ref.read(financeRepositoryProvider).restartBudgets(last.start);
    }
    await _keep(ref, MoneyMonths(startDay: months.startDay, carryOver: way));
  }

  static Future<void> _keep(WidgetRef ref, MoneyMonths months) =>
      ref.read(updateSettingsProvider)((s) => s.having(Setting.moneyMonths, months));

  Future<void> _pickStart(BuildContext context, WidgetRef ref, MoneyMonths months) async {
    final fmt = context.fmt;
    final picked = await pickOption<int>(
      context,
      title: context.l10n.financeMonthStart,
      selected: months.startDay,
      options: [for (var day = 1; day <= 31; day++) PickOption(day, _startLabel(fmt, day))],
    );
    if (picked?.value case final day?) {
      await _keep(ref, MoneyMonths(startDay: day, carryOver: months.carryOver));
    }
  }

  void _edit(BuildContext context, int? categoryId, String name, int? amount) =>
      showVSheet<void>(
        context,
        builder: (context) => _BudgetSheet(categoryId: categoryId, name: name, amount: amount),
      );
}

class _BudgetSheet extends ConsumerStatefulWidget {
  const _BudgetSheet({required this.categoryId, required this.name, required this.amount});

  final int? categoryId;
  final String name;
  final int? amount;

  @override
  ConsumerState<_BudgetSheet> createState() => _BudgetSheetState();
}

class _BudgetSheetState extends ConsumerState<_BudgetSheet> {
  late final _amount = TextEditingController(
    text: widget.amount == null ? '' : ref.read(formatsProvider).amountInput(widget.amount!),
  );
  bool _invalid = false;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  /// The new limit counts from this month. What is there from earlier stays.
  Future<void> _store(int? amount) async {
    final month = ref.read(moneyMonthProvider);
    final before = ref
        .read(monthBudgetsProvider(month))
        .where((status) => status.budget.categoryId == widget.categoryId)
        .firstOrNull;
    await ref
        .read(financeRepositoryProvider)
        .setBudget(
          categoryId: widget.categoryId,
          amount: amount,
          since: ref.read(moneyMonthsProvider).of(month).start,
          carried: before?.carried ?? 0,
        );
    if (mounted) Navigator.of(context).pop();
  }

  void _save() {
    final amount = context.fmt.readAmount(_amount.text);
    if (amount == null || amount <= 0) {
      setState(() => _invalid = true);
      return;
    }
    _store(amount);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return VSheet(
      title: widget.name,
      footer: Row(
        children: [
          if (widget.amount != null) ...[
            Expanded(
              child: VButton(
                label: l10n.financeBudgetRemove,
                kind: ButtonKind.glass,
                expand: true,
                onTap: () => _store(null),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: VButton(label: l10n.commonSave, expand: true, onTap: _save),
          ),
        ],
      ),
      child: AmountField(
        controller: _amount,
        label: l10n.financeBudgetField(widget.name),
        autofocus: true,
        error: _invalid ? l10n.financeAmountInvalid : null,
      ),
    );
  }
}
