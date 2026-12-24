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
  /// How much of an area is shown. More than this means the word is too common.
  static const _mostPerArea = 30;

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
              return _Results(found: found, limit: _mostPerArea);
            },
          ),
        ),
      ],
    );
  }
}

class _Results extends ConsumerWidget {
  const _Results({required this.found, required this.limit});

  final SearchResults found;
  final int limit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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

    final areas = <(String, List<Widget>)>[
      (
        l10n.navTasks,
        [
          for (final item in found.tasks.take(limit))
            row(
              item.task.isDone ? VIcon.check : VIcon.tasks,
              null,
              item.task.title,
              switch (item.task.completedDay ?? item.task.dueDay) {
                null => null,
                final day => fmt.relative(day, today),
              },
              () => go('/tasks/${item.id}'),
            ),
        ],
      ),
      (
        l10n.navHabits,
        [
          for (final habit in found.habits.take(limit))
            row(
              VIcon.parse(habit.icon),
              habit.hue,
              habit.name,
              habit.description,
              () => go('/habits/${habit.id}'),
            ),
        ],
      ),
      (
        l10n.moduleGoals,
        [
          for (final item in found.goals.take(limit))
            row(
              VIcon.goals,
              item.goal.hue,
              item.goal.title,
              item.goal.description,
              () => go('/goals/${item.goal.id}'),
            ),
        ],
      ),
      (
        l10n.moduleNotes,
        [
          for (final item in found.notes.take(limit))
            row(
              VIcon.notes,
              item.note.hue,
              item.label.isEmpty ? l10n.notesUntitled : item.label,
              item.note.title.isEmpty ? null : item.note.plainText.split('\n').first,
              () => go('/notes/${item.id}'),
            ),
        ],
      ),
      (
        l10n.moduleCalendar,
        [
          for (final event in found.events.take(limit))
            row(
              VIcon.calendar,
              event.hue,
              event.title,
              [
                fmt.date(event.startDay),
                if (event.location.isNotEmpty) event.location,
              ].join('  ·  '),
              () => go('/calendar?day=${event.startDay.iso}'),
            ),
        ],
      ),
      (
        l10n.moduleFinance,
        [
          for (final entry in found.entries.take(limit))
            row(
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
        ],
      ),
      (
        l10n.subsTitle,
        [
          for (final sub in found.subscriptions.take(limit))
            row(
              VIcon.repeat,
              sub.hue,
              sub.name,
              sub.note,
              () => showSubscriptionEditor(context, subscription: sub),
              value: fmt.money(sub.amount),
            ),
        ],
      ),
      (
        l10n.moduleJournal,
        [
          for (final item in found.journal.take(limit))
            row(
              VIcon.journal,
              null,
              fmt.fullDate(item.entry.day),
              item.entry.highlight.isEmpty ? item.entry.reflection : item.entry.highlight,
              () => go('/journal/${item.entry.day.iso}'),
            ),
        ],
      ),
    ];
    return Column(
      children: [
        for (final (title, rows) in areas)
          if (rows.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: FormGroup(title: title, children: rows),
            ),
      ],
    );
  }
}
