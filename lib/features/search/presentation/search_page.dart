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
import '../../../core/widgets/form.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../finance/presentation/entry_editor.dart';
import '../../finance/presentation/subscription_editor.dart';
import '../domain/search.dart';

/// Finds a word anywhere in the app.
class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _query = TextEditingController();

  @override
  void initState() {
    super.initState();
    _query.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = ref.watch(snapshotProvider);
    final asked = _query.text.trim().isNotEmpty;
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
          ),
        ),
        PageBox(
          top: 18,
          child: AsyncBody(
            value: data,
            builder: (context, snapshot) {
              if (!asked) {
                return EmptyState(
                  icon: VIcon.search,
                  title: l10n.searchIdleTitle,
                  message: l10n.searchIdleMessage,
                );
              }
              final found = SearchResults(snapshot, _query.text);
              if (found.isEmpty) {
                return EmptyState(
                  icon: VIcon.search,
                  title: l10n.commonNoResults,
                  message: l10n.searchNothingMessage,
                );
              }
              return _Results(key: ValueKey(_query.text), found: found);
            },
          ),
        ),
      ],
    );
  }
}

class _Results extends ConsumerStatefulWidget {
  const _Results({super.key, required this.found});

  final SearchResults found;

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

    Widget row(
      VIcon icon,
      Hue? hue,
      String label,
      String? detail,
      VoidCallback onTap, {
      String? value,
    }) => FormRow(
      icon: icon,
      iconColor: hue == null ? null : colors.hueInk(hue),
      label: label,
      detail: detail == null || detail.isEmpty ? null : detail,
      value: value,
      onTap: onTap,
    );

    Widget area<T>(String title, List<T> items, Widget Function(T item) row) {
      if (items.isEmpty) return const SizedBox.shrink();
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
          ),
        ),
        area(
          l10n.navHabits,
          found.habits,
          (habit) => row(
            VIcon.parse(habit.icon),
            habit.hue,
            habit.name,
            habit.description,
            () => go('/habits/${habit.id}'),
          ),
        ),
        area(
          l10n.moduleGoals,
          found.goals,
          (item) => row(
            VIcon.goals,
            item.goal.hue,
            item.goal.title,
            item.goal.description,
            () => go('/goals/${item.goal.id}'),
          ),
        ),
        area(
          l10n.moduleNotes,
          found.notes,
          (item) => row(
            VIcon.notes,
            item.note.hue,
            item.label.isEmpty ? l10n.notesUntitled : item.label,
            item.note.title.isEmpty ? null : item.note.plainText.split('\n').first,
            () => go('/notes/${item.id}'),
          ),
        ),
        area(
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
          ),
        ),
        area(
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
          l10n.subsTitle,
          found.subscriptions,
          (sub) => row(
            VIcon.repeat,
            sub.hue,
            sub.name,
            sub.note,
            () => showSubscriptionEditor(context, subscription: sub),
            value: fmt.money(sub.amount),
          ),
        ),
        area(
          l10n.moduleJournal,
          found.journal,
          (item) => row(
            VIcon.journal,
            null,
            fmt.fullDate(item.entry.day),
            item.entry.highlight.isEmpty ? item.entry.reflection : item.entry.highlight,
            () => go('/journal/${item.entry.day.iso}'),
          ),
        ),
        area(
          l10n.moduleReview,
          found.reviews,
          (review) => row(
            VIcon.review,
            null,
            l10n.hubReview(fmt.date(review.weekStart)),
            review.wins.isEmpty ? review.lessons : review.wins,
            () => go('/review?week=${review.weekStart.iso}'),
          ),
        ),
        area(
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
