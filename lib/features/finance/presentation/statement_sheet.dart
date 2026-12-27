import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/old_text.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../domain/finance.dart';
import '../domain/statement.dart';
import 'account_field.dart';
import 'finance_providers.dart';

/// The numbers of the months by their names, in the language of the app and
/// in English, which many banks use in their files.
Map<String, int> _monthNames(String locale) {
  final other = RegExp(r'[^\p{L}\d]', unicode: true);
  final names = <String, int>{};
  for (final language in {'en', locale}) {
    final symbols = DateFormat.MMMM(language).dateSymbols;
    for (final list in [
      symbols.MONTHS,
      symbols.STANDALONEMONTHS,
      symbols.SHORTMONTHS,
      symbols.STANDALONESHORTMONTHS,
    ]) {
      for (final (index, name) in list.indexed) {
        names[searchKey(name.replaceAll(other, ''))] = index + 1;
      }
    }
  }
  return names;
}

/// Lets the user choose a file from a bank and adds the payments in it.
Future<void> importStatement(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final locale = context.fmt.locale;
  try {
    final bytes = await ref.read(fileStoreProvider).open();
    if (bytes == null || !context.mounted) return;
    final months = _monthNames(locale);
    final statement = Statement.read(
      readOldText(bytes, language: locale.split('_').first),
      months: months,
    );
    final plan = statement == null
        ? null
        : StatementPlan.guess(
            statement,
            months: months,
            monthFirst: DateFormat.yMd(locale).pattern?.startsWith('M') ?? false,
          );
    if (plan == null) {
      return Toasts.show(context, l10n.statementEmpty, icon: VIcon.info);
    }
    await showVSheet<void>(
      context,
      builder: (_) => StatementSheet(statement: statement!, plan: plan, months: months),
    );
  } on Object {
    if (context.mounted) Toasts.show(context, l10n.dataErrorRead, icon: VIcon.alert);
  }
}

class StatementSheet extends ConsumerStatefulWidget {
  const StatementSheet({
    super.key,
    required this.statement,
    required this.plan,
    required this.months,
  });

  final Statement statement;

  /// What the columns seem to mean.
  final StatementPlan plan;
  final Map<String, int> months;

  @override
  ConsumerState<StatementSheet> createState() => _StatementSheetState();
}

class _StatementSheetState extends ConsumerState<StatementSheet> with SaveOnce {
  late StatementPlan _plan = widget.plan;
  late int? _accountId = ref.read(usualAccountProvider);
  late List<LedgerDraft> _found = _read();

  List<LedgerDraft> _read() {
    final today = ref.read(todayProvider);
    return [
      for (final draft in _plan.read(
        widget.statement,
        amountOf: ref.read(formatsProvider).readAmount,
        months: widget.months,
      ))
        // What has not happened yet comes with a later file.
        if (!draft.day.isAfter(today)) draft,
    ];
  }

  void _change(StatementPlan plan) => setState(() {
    _plan = plan;
    _found = _read();
  });

  Future<void> _save(List<LedgerDraft> fresh) => saveOnce(() async {
    final navigator = Navigator.of(context);
    final l10n = context.l10n;
    final repository = ref.read(financeRepositoryProvider);
    final guess = CategoryGuess(ref.read(entriesProvider).value ?? const []);
    final ids = await repository.saveEntries([
      for (final draft in fresh)
        LedgerDraft(
          kind: draft.kind,
          amount: draft.amount,
          day: draft.day,
          description: draft.description,
          categoryId: guess.of(draft.kind, draft.description),
          accountId: _accountId,
        ),
    ]);
    if (!mounted) return;
    navigator.pop();
    Toasts.show(
      navigator.context,
      l10n.statementAdded(ids.length),
      icon: VIcon.wallet,
      actionLabel: l10n.commonUndo,
      onAction: () => unawaited(repository.removeEntries(ids)),
    );
  });

  String _nameOf(int column) {
    final title = widget.statement.titles?[column] ?? '';
    return title.isEmpty ? context.l10n.statementColumn(context.fmt.number(column + 1)) : title;
  }

  Widget _column({
    required VIcon icon,
    required String label,
    required int? value,
    required StatementPlan Function(int? column) change,
    bool optional = false,
  }) {
    const none = -1;
    final l10n = context.l10n;
    return FormRow(
      icon: icon,
      label: label,
      value: value == null ? l10n.commonNone : _nameOf(value),
      onTap: () async {
        final picked = await pickOption<int>(
          context,
          title: label,
          selected: value ?? none,
          options: [
            if (optional) PickOption(none, l10n.commonNone, icon: VIcon.close),
            for (var i = 0; i < widget.statement.columns; i++)
              PickOption(i, _nameOf(i), detail: widget.statement.example(i)),
          ],
        );
        if (picked == null || !mounted) return;
        _change(change(picked.value == none ? null : picked.value));
      },
    );
  }

  /// Asks for one of two readings.
  Widget _either({
    required VIcon icon,
    required String label,
    required bool value,
    required String yes,
    required String no,
    required StatementPlan Function({required bool value}) change,
  }) => FormRow(
    icon: icon,
    label: label,
    value: value ? yes : no,
    onTap: () async {
      final picked = await pickOption<bool>(
        context,
        title: label,
        selected: value,
        options: [PickOption(true, yes), PickOption(false, no)],
      );
      if (picked?.value case final value? when mounted) _change(change(value: value));
    },
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fresh = newPayments(_found, ref.watch(entriesProvider).value ?? const []);
    final known = _found.length - fresh.length;
    return VSheet(
      title: l10n.statementTitle,
      footer: VButton(
        label: l10n.commonAdd,
        expand: true,
        onTap: fresh.isEmpty ? null : () => _save(fresh),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FitText(
            _found.isEmpty ? l10n.statementNothing : l10n.statementNew(fresh.length),
            maxLines: null,
            style: context.text.bodyStrong,
          ),
          if (known > 0) ...[
            const SizedBox(height: 4),
            Text(l10n.statementKnown(known), style: context.text.caption),
          ],
          if (fresh.isNotEmpty) ...[
            const SizedBox(height: 14),
            GlassPanel(
              shadow: false,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(children: [for (final draft in fresh.take(3)) _Payment(draft)]),
            ),
          ],
          const SizedBox(height: 18),
          FormGroup(
            title: l10n.statementColumns,
            children: [
              _column(
                icon: VIcon.calendar,
                label: l10n.financeFieldDay,
                value: _plan.day,
                change: (column) => _plan.copyWith(day: column),
              ),
              if (widget.statement.orderMatters(_plan.day))
                _either(
                  icon: VIcon.repeat,
                  label: l10n.statementOrder,
                  value: _plan.monthFirst,
                  yes: l10n.statementMonthFirst,
                  no: l10n.statementDayFirst,
                  change: ({required value}) => _plan.copyWith(monthFirst: value),
                ),
              _column(
                icon: VIcon.wallet,
                label: _plan.income == null ? l10n.financeFieldAmount : l10n.financeExpense,
                value: _plan.amount,
                change: (column) => _plan.copyWith(amount: column),
              ),
              _column(
                icon: VIcon.download,
                label: l10n.statementIncome,
                value: _plan.income,
                optional: true,
                change: (column) => _plan.copyWith(income: () => column),
              ),
              if (_plan.income == null)
                _either(
                  icon: VIcon.plus,
                  label: l10n.statementPlus,
                  value: _plan.flipped,
                  yes: l10n.financeExpense,
                  no: l10n.financeIncome,
                  change: ({required value}) => _plan.copyWith(flipped: value),
                ),
              _column(
                icon: VIcon.notes,
                label: l10n.financeFieldDescription,
                value: _plan.description,
                optional: true,
                change: (column) => _plan.copyWith(description: () => column),
              ),
            ],
          ),
          if (ref.watch(accountsProvider).value?.isNotEmpty ?? false) ...[
            const SizedBox(height: 18),
            FormGroup(
              children: [
                AccountField(
                  accountId: _accountId,
                  onChanged: (id) => setState(() => _accountId = id),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Payment extends StatelessWidget {
  const _Payment(this.draft);

  final LedgerDraft draft;

  @override
  Widget build(BuildContext context) {
    final income = draft.kind == EntryKind.income;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: SplitRow(
        lineGap: 2,
        start: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (draft.description.isNotEmpty)
              Text(
                draft.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.body,
              ),
            Text(context.fmt.date(draft.day), style: context.text.caption),
          ],
        ),
        end: Text(
          context.fmt.money(income ? draft.amount : -draft.amount, signed: true),
          style: context.text.bodyStrong.copyWith(
            color: income ? context.colors.success : null,
            fontFeatures: tabularFigures,
          ),
        ),
      ),
    );
  }
}
