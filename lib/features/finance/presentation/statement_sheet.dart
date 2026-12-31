import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/old_text.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/save_once.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';
import '../domain/bank_file.dart';
import '../domain/finance.dart';
import '../domain/statement.dart';
import 'account_field.dart';
import 'bank_memory.dart';
import 'category_rules_sheet.dart';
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
Future<void> importStatement(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.dataErrorRead, () async {
      final bytes = await ref.read(fileStoreProvider).open();
      if (bytes == null || !context.mounted) return;
      await openStatement(context, ref, bytes);
    });

/// Adds the payments in a file from a bank, whatever its format is.
Future<void> openStatement(BuildContext context, WidgetRef ref, Uint8List bytes) async {
  final locale = context.fmt.locale;
  final months = _monthNames(locale);
  final file = BankFile.read(
    readOldText(bytes, language: locale.split('_').first),
    months: months,
    monthFirst: context.fmt.numericDatePattern.startsWith('M'),
  );
  if (file == null) {
    return Toasts.show(context, context.l10n.statementEmpty, icon: VIcon.info);
  }
  final known = await BankMemory.of(ref, file);
  if (!context.mounted) return;
  await showVSheet<void>(
    context,
    builder: (_) => StatementSheet(file: file, months: months, memory: known),
  );
}

class StatementSheet extends ConsumerStatefulWidget {
  const StatementSheet({super.key, required this.file, required this.months, this.memory});

  final BankFile file;
  final Map<String, int> months;
  final BankMemory? memory;

  @override
  ConsumerState<StatementSheet> createState() => _StatementSheetState();
}

class _StatementSheetState extends ConsumerState<StatementSheet> with SaveOnce {
  late final Statement? _table = switch (widget.file) {
    BankTable(:final statement) => statement,
    BankList() => null,
  };
  late StatementPlan? _plan = switch (widget.file) {
    BankTable(:final plan) => widget.memory?.plan ?? plan,
    BankList() => null,
  };
  late int? _accountId = switch (widget.memory) {
    final memory? when ref.read(accountByIdProvider).containsKey(memory.accountId) =>
      memory.accountId,
    _ => ref.read(usualAccountProvider),
  };
  late List<LedgerDraft> _found = _read();

  /// The payments the user does not want, and the categories they chose.
  final _unwanted = <LedgerDraft>{};
  final _chosen = <LedgerDraft, int?>{};
  int _shown = 12;

  List<LedgerDraft> _read() {
    final today = ref.read(todayProvider);
    final all = switch (widget.file) {
      BankList(:final payments) => payments,
      BankTable(:final statement) => _plan!.read(
        statement,
        amountOf: ref.read(formatsProvider).readAmount,
        months: widget.months,
      ),
    };
    return [
      for (final draft in all)
        // What has not happened yet comes with a later file.
        if (!draft.day.isAfter(today)) draft,
    ];
  }

  void _change(StatementPlan plan) => setState(() {
    _plan = plan;
    _found = _read();
    _unwanted.clear();
    _chosen.clear();
  });

  int? _categoryOf(LedgerDraft draft, CategoryGuess guess) =>
      _chosen.containsKey(draft) ? _chosen[draft] : guess.of(draft.kind, draft.description);

  Future<void> _pickCategory(LedgerDraft draft, CategoryGuess guess) async {
    final picked = await pickCategory(
      context,
      ref,
      draft.kind == EntryKind.income ? CategoryModule.income : CategoryModule.expense,
      selected: _categoryOf(draft, guess),
    );
    if (picked == null || !mounted) return;
    setState(() {
      // What reads the same was paid for the same.
      for (final other in _found) {
        if (other.kind == draft.kind && other.description == draft.description) {
          _chosen[other] = picked.value;
        }
      }
    });
  }

  Future<void> _save(List<LedgerDraft> fresh, CategoryGuess guess) => saveOnce(() async {
    final navigator = Navigator.of(context);
    final l10n = context.l10n;
    final repository = ref.read(financeRepositoryProvider);
    final ids = await repository.saveEntries([
      for (final draft in fresh)
        LedgerDraft(
          kind: draft.kind,
          amount: draft.amount,
          day: draft.day,
          description: draft.description,
          categoryId: _categoryOf(draft, guess),
          accountId: _accountId,
        ),
    ]);
    await BankMemory(plan: _plan, accountId: _accountId).keep(ref, widget.file);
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
    final title = _table!.titles?[column] ?? '';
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
            for (var i = 0; i < _table!.columns; i++)
              PickOption(i, _nameOf(i), detail: _table.example(i)),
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
    final entries = ref.watch(entriesProvider).value ?? const <LedgerEntry>[];
    final lookup = ref.watch(categoryByIdProvider);
    final rules = ref.watch(categoryRulesProvider).value ?? const <CategoryRule>[];
    final guess = CategoryGuess(
      entries,
      rules: [
        for (final rule in rules)
          if (lookup[rule.categoryId]?.module case final module?)
            (
              words: rule.words,
              kind: module == CategoryModule.income ? EntryKind.income : EntryKind.expense,
              categoryId: rule.categoryId,
            ),
      ],
    );
    final fresh = newPayments(_found, entries);
    final wanted = [
      for (final draft in fresh)
        if (!_unwanted.contains(draft)) draft,
    ];
    final known = _found.length - fresh.length;
    return VSheet(
      title: l10n.statementTitle,
      footer: VButton(
        label: l10n.commonAdd,
        expand: true,
        onTap: wanted.isEmpty ? null : () => _save(wanted, guess),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FitText(
            _found.isEmpty ? l10n.statementNothing : l10n.statementNew(wanted.length),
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
              padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 14, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final draft in fresh.take(_shown))
                    _Payment(
                      draft,
                      category: lookup[_categoryOf(draft, guess)],
                      wanted: !_unwanted.contains(draft),
                      onWanted: () => setState(
                        () => _unwanted.contains(draft)
                            ? _unwanted.remove(draft)
                            : _unwanted.add(draft),
                      ),
                      onCategory: () => _pickCategory(draft, guess),
                    ),
                  if (fresh.length > _shown)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 10),
                      child: LinkAction(
                        label: l10n.reviewMore(fresh.length - _shown),
                        onTap: () => setState(() => _shown += 100),
                      ),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          FormGroup(
            children: [
              FormRow(
                icon: VIcon.spark,
                label: l10n.rulesTitle,
                value: rules.isEmpty ? l10n.commonNone : context.fmt.number(rules.length),
                onTap: () => showCategoryRules(context),
              ),
              if (ref.watch(accountsProvider).value?.isNotEmpty ?? false)
                AccountField(
                  accountId: _accountId,
                  onChanged: (id) => setState(() => _accountId = id),
                ),
            ],
          ),
          if (_plan case final plan?) ...[
            const SizedBox(height: 18),
            FormGroup(title: l10n.statementColumns, children: _columns(l10n, plan)),
          ],
        ],
      ),
    );
  }

  List<Widget> _columns(AppLocalizations l10n, StatementPlan plan) => [
    _column(
      icon: VIcon.calendar,
      label: l10n.financeFieldDay,
      value: plan.day,
      change: (column) => plan.copyWith(day: column),
    ),
    if (_table!.orderMatters(plan.day))
      _either(
        icon: VIcon.repeat,
        label: l10n.statementOrder,
        value: plan.monthFirst,
        yes: l10n.statementMonthFirst,
        no: l10n.statementDayFirst,
        change: ({required value}) => plan.copyWith(monthFirst: value),
      ),
    _column(
      icon: VIcon.wallet,
      label: plan.income == null ? l10n.financeFieldAmount : l10n.financeExpense,
      value: plan.amount,
      change: (column) => plan.copyWith(amount: column),
    ),
    _column(
      icon: VIcon.download,
      label: l10n.statementIncome,
      value: plan.income,
      optional: true,
      change: (column) => plan.copyWith(income: () => column),
    ),
    if (plan.income == null)
      _either(
        icon: VIcon.plus,
        label: l10n.statementPlus,
        value: plan.flipped,
        yes: l10n.financeExpense,
        no: l10n.financeIncome,
        change: ({required value}) => plan.copyWith(flipped: value),
      ),
    _column(
      icon: VIcon.notes,
      label: l10n.financeFieldDescription,
      value: plan.description,
      optional: true,
      change: (column) => plan.copyWith(description: () => column),
    ),
  ];
}

class _Payment extends StatelessWidget {
  const _Payment(
    this.draft, {
    required this.category,
    required this.wanted,
    required this.onWanted,
    required this.onCategory,
  });

  final LedgerDraft draft;
  final Category? category;
  final bool wanted;
  final VoidCallback onWanted;
  final VoidCallback onCategory;

  @override
  Widget build(BuildContext context) {
    final income = draft.kind == EntryKind.income;
    final day = context.fmt.date(draft.day);
    return Row(
      children: [
        VCheck(
          value: wanted,
          squared: true,
          label: draft.description.isEmpty ? day : draft.description,
          onChanged: (_) => onWanted(),
        ),
        Expanded(
          child: Opacity(
            opacity: wanted ? 1 : 0.45,
            child: Pressable(
              onTap: onCategory,
              scale: 0.985,
              child: Padding(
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
                      Text(
                        '$day  ·  ${context.categoryName(category)}',
                        style: context.text.caption,
                      ),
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
              ),
            ),
          ),
        ),
      ],
    );
  }
}
