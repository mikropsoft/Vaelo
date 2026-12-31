import 'package:collection/collection.dart';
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
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../domain/account.dart';
import '../domain/finance.dart';
import '../domain/finance_summary.dart';
import '../domain/money_filter.dart';
import 'entry_editor.dart';
import 'entry_tile.dart';
import 'finance_providers.dart';
import 'money_flow.dart';
import 'statement_sheet.dart';
import 'transfer_tile.dart';

class FinanceHistoryPage extends ConsumerStatefulWidget {
  const FinanceHistoryPage({super.key});

  @override
  ConsumerState<FinanceHistoryPage> createState() => _FinanceHistoryPageState();
}

class _FinanceHistoryPageState extends ConsumerState<FinanceHistoryPage> {
  final _search = TextEditingController();
  MoneyShow _show = MoneyShow.all;
  int? _categoryId;
  int? _accountId;
  DayRange? _range;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  /// This month and year and the ones before, or any days.
  Future<void> _pickRange() async {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.read(todayProvider);
    final months = ref.read(moneyMonthsProvider);
    final month = months.monthOf(today);
    final last = month.addMonths(-1);
    DayRange year(int year) => DayRange(Day(year, 1, 1), Day(year, 12, 31));
    final choices = [
      (l10n.rangeAny, null),
      (fmt.monthYear(month), months.of(month)),
      (fmt.monthYear(last), months.of(last)),
      (fmt.year(today), year(today.year)),
      (fmt.year(today.addMonths(-12)), year(today.year - 1)),
    ];
    final own = choices.length;
    final picked = await pickOption<int>(
      context,
      title: l10n.financeFieldDay,
      selected: switch (choices.indexWhere((choice) => choice.$2 == _range)) {
        < 0 => own,
        final index => index,
      },
      options: [
        for (final (index, (label, _)) in choices.indexed) PickOption(index, label),
        PickOption(own, l10n.rangeOwn, icon: VIcon.calendar),
      ],
    );
    if (picked == null || !mounted) return;
    if (picked.value != own) return setState(() => _range = choices[picked.value!].$2);
    final first = await pickDay(
      context,
      today: today,
      initial: _range?.start,
      last: today,
      title: l10n.rangeFirst,
    );
    if (first?.value == null || !mounted) return;
    final end = await pickDay(
      context,
      today: today,
      initial: _range?.end,
      first: first!.value,
      last: today,
      title: l10n.rangeLast,
    );
    if (end?.value == null || !mounted) return;
    setState(() => _range = DayRange(first.value!, end!.value!));
  }

  String _rangeLabel(DayRange range) {
    final fmt = context.fmt;
    if (range == DayRange.month(range.start)) return fmt.monthYear(range.start);
    final year = DayRange(Day(range.start.year, 1, 1), Day(range.start.year, 12, 31));
    return range == year ? fmt.year(range.start) : fmt.range(range);
  }

  void _reset() => setState(() {
    _search.clear();
    _show = MoneyShow.all;
    _categoryId = _accountId = null;
    _range = null;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final entries = ref.watch(entriesProvider);
    final lookup = ref.watch(categoryByIdProvider);
    final accounts = ref.watch(accountsProvider).value ?? const <Account>[];
    final accountById = ref.watch(accountByIdProvider);
    final transfers = ref.watch(transfersProvider).value ?? const <Transfer>[];
    final query = _search.text;
    final filter = MoneyFilter(
      show: _show,
      categoryId: _categoryId,
      accountId: _accountId,
      range: _range,
      query: query,
      asked: MoneyFilter.looksLikeAmount(query) ? fmt.readAmount(query) : null,
    );
    final visible = filter.entries(
      entries.value ?? const [],
      categoryNames: (entry) =>
          [for (final share in entry.shares) context.categoryName(lookup[share.categoryId])]
              .join('\n'),
    );
    final moved = filter.transfers(transfers, accountName: (id) => accountById[id]?.name ?? '');
    final entriesByDay = groupBy(visible, (e) => e.day);
    final movedByDay = groupBy(moved, (t) => t.day);
    final days = {...entriesByDay.keys, ...movedByDay.keys}.sorted((a, b) => b.compareTo(a));

    return VPage(
      title: l10n.financeHistory,
      actions: [
        IconOrb(
          icon: VIcon.download,
          label: l10n.statementImport,
          onTap: () => importStatement(context, ref),
        ),
        IconOrb(
          icon: VIcon.plus,
          label: l10n.financeAdd,
          onTap: () => showEntryEditor(context),
        ),
      ],
      slivers: [
        PageBox(
          top: 4,
          child: VTextField(
            controller: _search,
            hint: l10n.financeHistorySearch,
            icon: VIcon.search,
            textCapitalization: TextCapitalization.none,
          ),
        ),
        PageBox(
          top: 12,
          child: SegmentedGlass(
            value: _show,
            onChanged: (show) => setState(() {
              _show = show;
              _categoryId = null;
            }),
            segments: [
              Segment(MoneyShow.all, l10n.commonAll),
              Segment(MoneyShow.expenses, l10n.financeExpenses),
              Segment(MoneyShow.incomes, l10n.financeIncomes),
              if (transfers.isNotEmpty) Segment(MoneyShow.transfers, l10n.transfersTitle),
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: 7),
          sliver: SliverToBoxAdapter(
            child: ChipRail(
              padding: pageGutter(context),
              children: [
                VChip(
                  label: _range == null ? l10n.rangeAny : _rangeLabel(_range!),
                  icon: VIcon.calendar,
                  selected: _range != null,
                  onTap: _pickRange,
                  removeLabel: l10n.commonClear,
                  onRemove: _range == null ? null : () => setState(() => _range = null),
                ),
                for (final account in accounts)
                  VChip(
                    label: account.name,
                    icon: VIcon.parse(account.icon),
                    color: context.colors.hue(account.hue),
                    selected: _accountId == account.id,
                    onTap: () => setState(
                      () => _accountId = _accountId == account.id ? null : account.id,
                    ),
                  ),
                if (_show.kind case final kind?)
                  for (final category in ref.watch(
                    categoriesOfProvider(
                      kind == EntryKind.income ? CategoryModule.income : CategoryModule.expense,
                    ),
                  ))
                    VChip(
                      label: context.categoryName(category),
                      icon: VIcon.parse(category.icon),
                      color: context.colors.hue(category.hue),
                      selected: _categoryId == category.id,
                      onTap: () => setState(
                        () => _categoryId = _categoryId == category.id ? null : category.id,
                      ),
                    ),
              ],
            ),
          ),
        ),
        if (days.isEmpty)
          PageBox(
            top: 20,
            child: AsyncBody(
              value: entries,
              onRetry: () => ref.invalidate(entriesProvider),
              builder: (context, all) => all.isEmpty && transfers.isEmpty
                  ? EmptyState(
                      icon: VIcon.wallet,
                      title: l10n.financeEmptyTitle,
                      message: l10n.financeEmptyMessage,
                    )
                  : EmptyState(
                      icon: VIcon.search,
                      title: l10n.commonNoResults,
                      message: l10n.commonNoResultsMessage,
                      actionLabel: l10n.tasksFilterReset,
                      onAction: _reset,
                    ),
            ),
          )
        else ...[
          if (visible.isNotEmpty)
            PageBox(
              top: 14,
              child: _Totals(entries: visible, kind: _show.kind, amountOf: filter.amountOf),
            ),
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              pageGutter(context),
              18,
              pageGutter(context),
              0,
            ),
            sliver: SliverList.builder(
              itemCount: days.length,
              itemBuilder: (context, i) {
                final day = days[i];
                final list = entriesByDay[day] ?? const <LedgerEntry>[];
                final net = list.fold(0, (sum, entry) {
                  final amount = filter.amountOf(entry);
                  return entry.kind == EntryKind.income ? sum + amount : sum - amount;
                });
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 4, end: 4, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                fmt.relative(day, today),
                                style: context.text.labelSoft,
                              ),
                            ),
                            if (list.isNotEmpty)
                              Text(
                                fmt.money(net, signed: true),
                                style: context.text.caption.copyWith(
                                  fontFeatures: tabularFigures,
                                ),
                              ),
                          ],
                        ),
                      ),
                      GlassPanel(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Column(
                          children: [
                            for (final entry in list) EntryTile(entry: entry),
                            for (final transfer in movedByDay[day] ?? const <Transfer>[])
                              TransferTile(transfer: transfer),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

/// What everything in the list comes to.
class _Totals extends StatelessWidget {
  const _Totals({required this.entries, required this.kind, required this.amountOf});

  final List<LedgerEntry> entries;

  /// The only kind in the list, or null for both.
  final EntryKind? kind;
  final int Function(LedgerEntry entry) amountOf;

  @override
  Widget build(BuildContext context) {
    final (:income, :expense) = totalsOf(entries, amountOf: amountOf);
    final text = context.text;
    return GlassPanel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (kind != EntryKind.expense)
                Expanded(
                  child: MoneyFlow(kind: EntryKind.income, amount: income),
                ),
              if (kind == null) const SizedBox(width: 12),
              if (kind != EntryKind.income)
                Expanded(
                  child: MoneyFlow(kind: EntryKind.expense, amount: expense),
                ),
            ],
          ),
          if (kind == null) ...[
            const SizedBox(height: 12),
            SplitRow(
              start: Text(context.l10n.financeNetPast, style: text.labelSoft),
              end: Text(
                context.fmt.money(income - expense),
                style: text.bodyStrong.copyWith(fontFeatures: tabularFigures),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
