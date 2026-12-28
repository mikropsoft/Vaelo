import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../domain/account.dart';
import '../domain/finance.dart';
import '../domain/finance_summary.dart';
import 'entry_editor.dart';
import 'entry_tile.dart';
import 'finance_providers.dart';
import 'money_flow.dart';
import 'statement_sheet.dart';

class FinanceHistoryPage extends ConsumerStatefulWidget {
  const FinanceHistoryPage({super.key});

  @override
  ConsumerState<FinanceHistoryPage> createState() => _FinanceHistoryPageState();
}

class _FinanceHistoryPageState extends ConsumerState<FinanceHistoryPage> {
  final _search = TextEditingController();
  EntryKind? _kind;
  int? _categoryId;
  int? _accountId;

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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final entries = ref.watch(entriesProvider);
    final lookup = ref.watch(categoryByIdProvider);
    final search = TextSearch(_search.text);
    final accounts = ref.watch(accountsProvider).value ?? const <Account>[];
    final visible = (entries.value ?? const <LedgerEntry>[])
        .where(
          (e) =>
              (_kind == null || e.kind == _kind) &&
              (_categoryId == null || e.categoryId == _categoryId) &&
              (_accountId == null || e.accountId == _accountId) &&
              search.finds(
                e,
                () => [e.description],
                more: context.categoryName(lookup[e.categoryId]),
              ),
        )
        .toList();
    final days = groupBy(visible, (e) => e.day).entries.toList();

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
            value: _kind,
            onChanged: (k) => setState(() {
              _kind = k;
              _categoryId = null;
            }),
            segments: [
              Segment(null, l10n.commonAll),
              Segment(EntryKind.expense, l10n.financeExpenses),
              Segment(EntryKind.income, l10n.financeIncomes),
            ],
          ),
        ),
        if (_kind != null || accounts.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsets.only(top: 7),
            sliver: SliverToBoxAdapter(
              child: ChipRail(
                padding: pageGutter(context),
                children: [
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
                  if (_kind case final kind?)
                    for (final category in ref.watch(
                      categoriesOfProvider(
                        kind == EntryKind.income
                            ? CategoryModule.income
                            : CategoryModule.expense,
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
              builder: (context, all) => all.isEmpty
                  ? EmptyState(
                      icon: VIcon.wallet,
                      title: l10n.financeEmptyTitle,
                      message: l10n.financeEmptyMessage,
                    )
                  : EmptyState(
                      icon: VIcon.search,
                      title: l10n.commonNoResults,
                      message: l10n.commonNoResultsMessage,
                    ),
            ),
          )
        else ...[
          PageBox(
            top: 14,
            child: _Totals(entries: visible, kind: _kind),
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
                final MapEntry(key: day, value: list) = days[i];
                final net = list.fold(0, (sum, e) => sum + e.signedAmount);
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
                          children: [for (final entry in list) EntryTile(entry: entry)],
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
  const _Totals({required this.entries, required this.kind});

  final List<LedgerEntry> entries;

  /// The only kind in the list, or null for both.
  final EntryKind? kind;

  @override
  Widget build(BuildContext context) {
    final (:income, :expense) = totalsOf(entries);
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
