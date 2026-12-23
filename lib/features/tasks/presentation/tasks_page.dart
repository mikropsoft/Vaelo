import 'dart:ui' show lerpDouble;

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
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../domain/task.dart';
import '../domain/task_filters.dart';
import 'task_editor.dart';
import 'task_labels.dart';
import 'task_tile.dart';

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => const TaskFilter();

  void set(TaskFilter filter) => state = filter;
}

final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(
  TaskFilterNotifier.new,
);

class TasksPage extends ConsumerStatefulWidget {
  const TasksPage({super.key});

  @override
  ConsumerState<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends ConsumerState<TasksPage> {
  final _search = TextEditingController();
  final _quick = TextEditingController();
  final _quickFocus = FocusNode();
  bool _searching = false;

  /// Order while a drag is being saved, so the row does not jump back.
  List<int>? _pendingOrder;

  @override
  void dispose() {
    _search.dispose();
    _quick.dispose();
    _quickFocus.dispose();
    super.dispose();
  }

  TaskFilter get _filter => ref.read(taskFilterProvider);
  void _setFilter(TaskFilter filter) => ref.read(taskFilterProvider.notifier).set(filter);

  Future<void> _quickAdd(TaskView view) async {
    final title = _quick.text.trim();
    if (title.isEmpty) {
      await showTaskEditor(
        context,
        day: view == TaskView.today ? ref.read(todayProvider) : null,
      );
      return;
    }
    _quick.clear();
    final today = ref.read(todayProvider);
    await ref
        .read(taskRepositoryProvider)
        .save(
          TaskDraft(
            title: title,
            dueDay: switch (view) {
              TaskView.today => today,
              TaskView.upcoming => today.addDays(1),
              _ => null,
            },
          ),
        );
    _quickFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = ref.watch(taskFilterProvider);
    final tasks = ref.watch(tasksProvider);
    final now = ref.watch(nowProvider);
    ref.listen(tasksProvider, (_, _) => _pendingOrder = null);

    return VPage(
      title: l10n.tasksTitle,
      isTab: true,
      actions: [
        IconOrb(
          icon: _searching ? VIcon.close : VIcon.search,
          label: _searching ? l10n.commonClose : l10n.commonSearch,
          active: _searching,
          onTap: () {
            setState(() => _searching = !_searching);
            if (!_searching) {
              _search.clear();
              _setFilter(_filter.copyWith(query: ''));
            }
          },
        ),
        IconOrb(
          icon: VIcon.filter,
          label: l10n.commonFilter,
          active: filter.hasFacets,
          badge: filter.hasFacets,
          onTap: () => showVSheet<void>(context, builder: (_) => const _FilterSheet()),
        ),
      ],
      slivers: [
        PageBox(
          child: AnimatedSize(
            duration: Motion.base,
            curve: Motion.ease,
            child: _searching
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: VTextField(
                      controller: _search,
                      autofocus: true,
                      hint: l10n.tasksSearchHint,
                      icon: VIcon.search,
                      textCapitalization: TextCapitalization.none,
                      onChanged: (q) => _setFilter(_filter.copyWith(query: q)),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ),
        SliverToBoxAdapter(
          child: _ViewRail(items: tasks.value ?? const [], now: now),
        ),
        if (filter.view != TaskView.done && filter.view != TaskView.overdue)
          PageBox(
            top: 14,
            child: VTextField(
              controller: _quick,
              focusNode: _quickFocus,
              hint: filter.view == TaskView.today ? l10n.tasksQuickAdd : l10n.tasksQuickAddAny,
              icon: VIcon.plus,
              maxLength: 160,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _quickAdd(filter.view),
              suffix: IconOrb(
                icon: VIcon.pen,
                label: l10n.tasksNew,
                size: 38,
                onTap: () {
                  final title = _quick.text;
                  _quick.clear();
                  showTaskEditor(
                    context,
                    title: title,
                    day: filter.view == TaskView.today ? ref.read(todayProvider) : null,
                  );
                },
              ),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 14)),
        if (!tasks.hasValue)
          PageBox(
            child: AsyncBody(
              value: tasks,
              onRetry: () => ref.invalidate(tasksProvider),
              builder: (_, _) => const SizedBox.shrink(),
            ),
          )
        else
          ..._list(context, filter, filter.apply(tasks.requireValue, now)),
      ],
    );
  }

  List<Widget> _list(BuildContext context, TaskFilter filter, List<TaskItem> visible) {
    if (visible.isEmpty) return [PageBox(child: _empty(context, filter))];
    final gutter = EdgeInsets.symmetric(horizontal: pageGutter(context));

    if (filter.view == TaskView.upcoming) {
      final today = ref.watch(todayProvider);
      final byDay = visible.groupListsBy((t) => t.task.dueDay!);
      var index = 0;
      return [
        for (final MapEntry(key: day, value: items) in byDay.entries)
          SliverPadding(
            padding: gutter,
            sliver: SliverList.list(
              children: [
                SectionHeader(
                  title: context.fmt.relative(day, today),
                  top: index == 0 ? 4 : 16,
                ),
                for (final item in items) _row(item, index++, showDay: false),
              ],
            ),
          ),
      ];
    }

    final sortable =
        (filter.view == TaskView.today || filter.view == TaskView.all) && filter.query.isEmpty;
    if (!sortable) {
      return [
        SliverPadding(
          padding: gutter,
          sliver: SliverList.builder(
            itemCount: visible.length,
            itemBuilder: (context, i) => _row(visible[i], i),
          ),
        ),
      ];
    }

    final pending = _pendingOrder;
    final open = [
      for (final item in visible)
        if (!item.task.isDone) item,
    ];
    if (pending != null) {
      open.sort((a, b) => pending.indexOf(a.id).compareTo(pending.indexOf(b.id)));
    }
    final done = visible.where((t) => t.task.isDone).toList();
    return [
      SliverPadding(
        padding: gutter,
        sliver: SliverReorderableList(
          itemCount: open.length,
          proxyDecorator: _liftedRow,
          onReorderItem: (from, to) {
            final ids = [for (final item in open) item.id];
            ids.insert(to, ids.removeAt(from));
            setState(() => _pendingOrder = ids);
            ref.read(taskRepositoryProvider).reorder(ids);
          },
          itemBuilder: (context, i) => ReorderableDelayedDragStartListener(
            key: ValueKey(open[i].id),
            index: i,
            child: _row(open[i], i, showDay: filter.view == TaskView.all),
          ),
        ),
      ),
      if (done.isNotEmpty)
        SliverPadding(
          padding: gutter,
          sliver: SliverList.list(
            children: [
              SectionHeader(title: context.l10n.tasksViewDone, top: 14),
              for (final (i, item) in done.indexed) _row(item, i),
            ],
          ),
        ),
    ];
  }

  Widget _row(TaskItem item, int index, {bool showDay = true}) => Padding(
    key: ValueKey('row-${item.id}'),
    padding: const EdgeInsets.only(bottom: 10),
    child: Entrance(
      index: index,
      child: TaskTile(item: item, showDay: showDay),
    ),
  );

  Widget _liftedRow(Widget child, int index, Animation<double> animation) => AnimatedBuilder(
    animation: animation,
    child: child,
    builder: (context, child) => Transform.scale(
      scale: lerpDouble(1, 1.03, Curves.easeOut.transform(animation.value)),
      child: child,
    ),
  );

  Widget _empty(BuildContext context, TaskFilter filter) {
    final l10n = context.l10n;
    if (filter.query.isNotEmpty || filter.hasFacets) {
      return EmptyState(
        icon: VIcon.search,
        title: l10n.commonNoResults,
        message: l10n.commonNoResultsMessage,
      );
    }
    final (icon, title, message) = switch (filter.view) {
      TaskView.today => (VIcon.today, l10n.tasksEmptyTodayTitle, l10n.tasksEmptyTodayMessage),
      TaskView.upcoming => (
        VIcon.calendar,
        l10n.tasksEmptyUpcomingTitle,
        l10n.tasksEmptyUpcomingMessage,
      ),
      TaskView.overdue => (
        VIcon.check,
        l10n.tasksEmptyOverdueTitle,
        l10n.tasksEmptyOverdueMessage,
      ),
      TaskView.all => (VIcon.tasks, l10n.tasksEmptyAllTitle, l10n.tasksEmptyAllMessage),
      TaskView.done => (VIcon.trophy, l10n.tasksEmptyDoneTitle, l10n.tasksEmptyDoneMessage),
    };
    return EmptyState(icon: icon, title: title, message: message);
  }
}

class _ViewRail extends ConsumerWidget {
  const _ViewRail({required this.items, required this.now});

  final List<TaskItem> items;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final filter = ref.watch(taskFilterProvider);
    final today = Day.of(now);
    int count(TaskView view) =>
        TaskFilter(view: view)
            .apply(items, now)
            .where((t) => view == TaskView.done || !t.task.isDone)
            .length;
    String label(TaskView view) => switch (view) {
      TaskView.today => l10n.tasksViewToday,
      TaskView.upcoming => l10n.tasksViewUpcoming,
      TaskView.overdue => l10n.tasksViewOverdue,
      TaskView.all => l10n.tasksViewAll,
      TaskView.done => l10n.tasksViewDone,
    };
    return ChipRail(
      key: ValueKey(today),
      padding: pageGutter(context),
      children: [
        for (final view in TaskView.values)
          Builder(
            builder: (context) {
              final n = count(view);
              return VChip(
                label: n == 0 ? label(view) : '${label(view)}  ${context.fmt.number(n)}',
                selected: filter.view == view,
                color: view == TaskView.overdue && n > 0 ? context.colors.danger : null,
                onTap: () =>
                    ref.read(taskFilterProvider.notifier).set(filter.copyWith(view: view)),
              );
            },
          ),
      ],
    );
  }
}

class _FilterSheet extends ConsumerWidget {
  const _FilterSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final filter = ref.watch(taskFilterProvider);
    final tags = ref.watch(tagsProvider).value ?? const [];
    void set(TaskFilter next) => ref.read(taskFilterProvider.notifier).set(next);

    Widget wrap(List<Widget> chips) => Wrap(spacing: 8, runSpacing: 8, children: chips);

    return VSheet(
      title: l10n.tasksFilterTitle,
      trailing: filter.hasFacets
          ? LinkAction(
              label: l10n.tasksFilterReset,
              onTap: () => set(TaskFilter(view: filter.view, query: filter.query)),
            )
          : null,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FormBlock(
            label: l10n.tasksFieldPriority,
            child: wrap([
              for (final p in TaskPriority.values)
                VChip(
                  label: priorityLabel(l10n, p),
                  icon: VIcon.flag,
                  selected: filter.priority == p,
                  onTap: () =>
                      set(filter.copyWith(priority: () => filter.priority == p ? null : p)),
                ),
            ]),
          ),
          const SizedBox(height: 20),
          FormBlock(
            label: l10n.categoryField,
            child: wrap([
              for (final c in ref.watch(categoriesOfProvider(CategoryModule.task)))
                VChip(
                  label: context.categoryName(c),
                  icon: VIcon.parse(c.icon),
                  color: context.colors.hue(c.hue),
                  selected: filter.categoryId == c.id,
                  onTap: () => set(
                    filter.copyWith(categoryId: () => filter.categoryId == c.id ? null : c.id),
                  ),
                ),
            ]),
          ),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: 20),
            FormBlock(
              label: l10n.tagsField,
              child: wrap([
                for (final tag in tags)
                  VChip(
                    label: '#${tag.name}',
                    selected: filter.tagId == tag.id,
                    onTap: () => set(
                      filter.copyWith(tagId: () => filter.tagId == tag.id ? null : tag.id),
                    ),
                  ),
              ]),
            ),
          ],
        ],
      ),
    );
  }
}
