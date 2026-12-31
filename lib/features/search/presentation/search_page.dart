import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../finance/presentation/entry_editor.dart';
import '../../finance/presentation/subscription_editor.dart';
import '../domain/search.dart';
import 'recent_searches.dart';

/// Finds a word anywhere in the app.
class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  /// How long the typing has to rest. Going through everything after each
  /// letter would make the keyboard wait on slow phones.
  static const _rest = Duration(milliseconds: 160);

  final _query = TextEditingController();
  Timer? _waiting;

  /// What is shown now. It follows the field after a short rest.
  String _asked = '';
  SearchArea? _area;

  @override
  void initState() {
    super.initState();
    _query.addListener(_onTyped);
  }

  void _onTyped() {
    final query = _query.text.trim();
    _waiting?.cancel();
    if (query == _asked) return;
    if (query.isEmpty) return _ask();
    _waiting = Timer(_rest, _ask);
  }

  void _ask() => setState(() => _asked = _query.text.trim());

  void _remember() => unawaited(ref.read(recentSearchesProvider.notifier).add(_asked));

  void _again(String query) {
    _query.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    _waiting?.cancel();
    _ask();
  }

  @override
  void dispose() {
    _waiting?.cancel();
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = ref.watch(snapshotProvider);
    final nameOf = ref.watch(categoryNamesProvider(l10n));
    return VPage(
      title: l10n.commonSearch,
      slivers: [
        PageBox(
          top: 4,
          child: VTextField(
            controller: _query,
            hint: l10n.searchHint,
            icon: VIcon.search,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _remember(),
          ),
        ),
        PageBox(
          top: 18,
          child: AsyncBody(
            value: data,
            builder: (context, snapshot) {
              if (_asked.isEmpty) return _Idle(onPick: _again);
              final found = SearchResults(snapshot, _asked, categoryName: nameOf);
              if (found.isEmpty) {
                return EmptyState(
                  icon: VIcon.search,
                  title: l10n.commonNoResults,
                  message: l10n.searchNothingMessage,
                );
              }
              final areas = found.areas;
              final area = areas.contains(_area) ? _area : null;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (areas.length > 1)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Wrap(
                        spacing: 8,
                        children: [
                          for (final one in areas)
                            VChip(
                              label:
                                  '${_areaLabel(l10n, one)} · ${context.fmt.number(found.countIn(one))}',
                              selected: area == one,
                              onTap: () => setState(() => _area = area == one ? null : one),
                            ),
                        ],
                      ),
                    ),
                  _Results(
                    key: ValueKey((_asked, area)),
                    found: found,
                    only: area,
                    onOpen: _remember,
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

String _areaLabel(AppLocalizations l10n, SearchArea area) => switch (area) {
  SearchArea.tasks => l10n.navTasks,
  SearchArea.habits => l10n.navHabits,
  SearchArea.goals => l10n.moduleGoals,
  SearchArea.notes => l10n.moduleNotes,
  SearchArea.calendar => l10n.moduleCalendar,
  SearchArea.money => l10n.moduleFinance,
  SearchArea.journal => l10n.moduleJournal,
  SearchArea.review => l10n.moduleReview,
};

/// What was searched for before, as long as nothing is typed.
class _Idle extends ConsumerWidget {
  const _Idle({required this.onPick});

  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final recent = ref.watch(recentSearchesProvider).value ?? const <String>[];
    if (recent.isEmpty) {
      return EmptyState(
        icon: VIcon.search,
        title: l10n.searchIdleTitle,
        message: l10n.searchIdleMessage,
      );
    }
    final searches = ref.read(recentSearchesProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.searchRecent,
          top: 4,
          trailing: LinkAction(label: l10n.searchForget, onTap: searches.clear),
        ),
        FormGroup(
          children: [
            for (final query in recent)
              FormRow(
                icon: VIcon.clock,
                label: query,
                onTap: () => onPick(query),
                trailing: IconOrb(
                  icon: VIcon.close,
                  label: l10n.filterRemove(query),
                  size: 40,
                  quiet: true,
                  onTap: () => searches.remove(query),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Results extends ConsumerStatefulWidget {
  const _Results({super.key, required this.found, required this.onOpen, this.only});

  final SearchResults found;

  /// The only area to show, or null for all.
  final SearchArea? only;

  /// Called when something of it is opened.
  final VoidCallback onOpen;

  @override
  ConsumerState<_Results> createState() => _ResultsState();
}

class _ResultsState extends ConsumerState<_Results> {
  /// How much of an area is shown until the rest is asked for.
  static const _first = 20;

  final _open = <String>{};

  @override
  Widget build(BuildContext context) {
    final found = widget.found;
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final today = ref.watch(todayProvider);
    void go(String route) => context.push(route);

    final search = found.search;
    final nameOf = ref.watch(categoryNamesProvider(l10n));

    /// Shows [detail], unless the words are only in the other [texts] or in the
    /// name of the category. Then it is the part around them.
    String? detailOf(String label, String? detail, List<String> texts, int? categoryId) {
      bool has(String text) => search.marksIn(text).isNotEmpty;
      if (has(label) || has(detail ?? '')) return detail;
      final other = [...texts, nameOf(categoryId)].map(search.excerpt).nonNulls.firstOrNull;
      return other ?? detail;
    }

    Widget row(
      VIcon icon,
      Hue? hue,
      String label,
      String? detail,
      VoidCallback onTap, {
      String? value,
      List<String> texts = const [],
      int? categoryId,
    }) {
      final shown = detailOf(label, detail, texts, categoryId);
      return FormRow(
        icon: icon,
        iconColor: hue == null ? null : colors.hueInk(hue),
        label: label,
        detail: shown == null || shown.isEmpty ? null : shown,
        value: value,
        onTap: () {
          widget.onOpen();
          onTap();
        },
        search: search,
      );
    }

    Widget area<T>(SearchArea area, String title, List<T> items, Widget Function(T item) row) {
      if (items.isEmpty || (widget.only ?? area) != area) return const SizedBox.shrink();
      final hidden = _open.contains(title) ? 0 : math.max(0, items.length - _first);
      return Padding(
        padding: const EdgeInsets.only(bottom: 22),
        child: FormGroup(
          title: title,
          children: [
            for (final item in items.take(items.length - hidden)) row(item),
            if (hidden > 0)
              FormRow(
                icon: VIcon.down,
                label: l10n.reviewMore(hidden),
                onTap: () => setState(() => _open.add(title)),
              ),
          ],
        ),
      );
    }

    return Column(
      children: [
        area(
          SearchArea.tasks,
          l10n.navTasks,
          found.tasks,
          (item) => row(
            item.task.isDone ? VIcon.check : VIcon.tasks,
            null,
            item.task.title,
            switch (item.task.completedDay ?? item.task.dueDay) {
              null => null,
              final day => fmt.relative(day, today),
            },
            () => go('/tasks/${item.id}'),
            texts: item.texts,
            categoryId: item.task.categoryId,
          ),
        ),
        area(
          SearchArea.habits,
          l10n.navHabits,
          found.habits,
          (habit) => row(
            VIcon.parse(habit.icon),
            habit.hue,
            habit.name,
            habit.description,
            () => go('/habits/${habit.id}'),
            categoryId: habit.categoryId,
          ),
        ),
        area(
          SearchArea.goals,
          l10n.moduleGoals,
          found.goals,
          (item) => row(
            VIcon.goals,
            item.goal.hue,
            item.goal.title,
            item.goal.description,
            () => go('/goals/${item.goal.id}'),
            texts: SearchResults.textsOfGoal(item),
            categoryId: item.goal.categoryId,
          ),
        ),
        area(
          SearchArea.notes,
          l10n.moduleNotes,
          found.notes,
          (item) => row(
            VIcon.notes,
            item.note.hue,
            item.label.isEmpty ? l10n.notesUntitled : item.label,
            item.note.title.isEmpty ? null : item.note.plainText.split('\n').first,
            () => go('/notes/${item.id}'),
            texts: item.texts,
            categoryId: item.note.categoryId,
          ),
        ),
        area(
          SearchArea.calendar,
          l10n.moduleCalendar,
          found.events,
          (event) => row(
            VIcon.calendar,
            event.hue,
            event.title,
            [
              fmt.date(event.startDay),
              if (event.location.isNotEmpty) event.location,
            ].join('  ·  '),
            () => go('/calendar?day=${event.startDay.iso}'),
            texts: SearchResults.textsOfEvent(event),
          ),
        ),
        area(
          SearchArea.money,
          l10n.moduleFinance,
          found.entries,
          (entry) => row(
            VIcon.wallet,
            null,
            entry.description,
            [
              fmt.date(entry.day),
              context.categoryName(ref.watch(categoryByIdProvider)[entry.categoryId]),
            ].join('  ·  '),
            () => showEntryEditor(context, entry: entry),
            value: fmt.money(entry.amount),
          ),
        ),
        area(
          SearchArea.money,
          l10n.subsTitle,
          found.subscriptions,
          (sub) => row(
            VIcon.repeat,
            sub.hue,
            sub.name,
            sub.note,
            () => showSubscriptionEditor(context, subscription: sub),
            categoryId: sub.categoryId,
            value: fmt.money(sub.amount),
          ),
        ),
        area(
          SearchArea.journal,
          l10n.moduleJournal,
          found.journal,
          (item) => row(
            VIcon.journal,
            null,
            fmt.fullDate(item.entry.day),
            item.entry.highlight.isEmpty ? item.entry.reflection : item.entry.highlight,
            () => go('/journal/${item.entry.day.iso}'),
            texts: item.texts,
          ),
        ),
        area(
          SearchArea.review,
          l10n.moduleReview,
          found.reviews,
          (review) => row(
            VIcon.review,
            null,
            l10n.hubReview(fmt.date(review.weekStart)),
            review.wins.isEmpty ? review.lessons : review.wins,
            () => go('/review?week=${review.weekStart.iso}'),
            texts: SearchResults.textsOfReview(review),
          ),
        ),
        area(
          SearchArea.review,
          l10n.reviewIntentions,
          found.intentions,
          (intention) => row(
            intention.done ? VIcon.check : VIcon.flag,
            null,
            intention.title,
            l10n.hubReview(fmt.date(intention.weekStart)),
            () => go('/review?week=${intention.weekStart.iso}'),
          ),
        ),
      ],
    );
  }
}
