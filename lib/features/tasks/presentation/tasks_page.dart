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
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../domain/task.dart';
import '../domain/task_filters.dart';
import 'picked_tasks_bar.dart';
import 'quick_task_field.dart';
import 'task_actions.dart';
import 'task_editor.dart';
import 'task_filter_sheet.dart';
import 'task_tile.dart';

class TasksPage extends ConsumerStatefulWidget {
  const TasksPage({super.key});

  @override
  ConsumerState<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends ConsumerState<TasksPage> {
  final _search = TextEditingController();
  bool _searching = false;

  /// Order while a drag is being saved, so the row does not jump back.
  List<int>? _pendingOrder;

  /// The tasks picked to do something with together. Null while not picking.
  Set<int>? _picked;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  TaskFilter get _filter => ref.read(taskFilterProvider);
  void _setFilter(TaskFilter filter) => ref.read(taskFilterProvider.notifier).set(filter);

  void _pick(int id) => setState(() {
    final picked = _picked!;
    picked.contains(id) ? picked.remove(id) : picked.add(id);
  });

  Future<void> _withPicked(
    List<Task> tasks,
    Future<bool> Function(BuildContext context, WidgetRef ref, List<Task> tasks) act,
  ) async {
    final done = await act(context, ref, tasks);
    if (done && mounted) setState(() => _picked = null);
  }

  /// When a task written down in [view] is due.
  Day? _usualDay(TaskView view, Day today) => switch (view) {
    TaskView.today => today,
    TaskView.upcoming => today.addDays(1),
    _ => null,
  };

  void _added(TaskDraft draft, TaskView view) {
    final today = ref.read(todayProvider);
    final day = draft.dueDay;
    final hidden = switch (view) {
      TaskView.today => day != today,
      TaskView.upcoming => day == today,
      TaskView.undated => day != null,
      _ => false,
    };
    if (day == null || !hidden) return;
    Toasts.show(
      context,
      context.l10n.tasksQuickAdded(context.fmt.relative(day, today)),
      icon: VIcon.calendar,
    );
  }

  void _resetFilter() => _setFilter(_filter.bare.copyWith(query: _filter.query));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = ref.watch(taskFilterProvider);
    final tasks = ref.watch(tasksProvider);
    final now = ref.watch(nowProvider);
    final order = ref.watch(settingsProvider.select((s) => s.taskOrder));
    ref.listen(tasksProvider, (_, _) => _pendingOrder = null);
    final visible = filter.apply(
      tasks.value ?? const [],
      now,
      order: order,
      categoryName: ref.watch(categoryNamesProvider(l10n)),
    );
    final picked = _picked;
    final chosen = [
      for (final item in visible)
        if (picked?.contains(item.id) ?? false) item.task,
    ];

    final page = VPage(
      title: picked == null ? l10n.tasksTitle : l10n.tasksSelected(chosen.length),
      isTab: true,
      actions: [
        if (picked != null) ...[
          IconOrb(
            icon: VIcon.checkbox,
            label: l10n.tasksSelectAll,
            onTap: () => setState(() => _picked = {for (final item in visible) item.id}),
          ),
          IconOrb(
            icon: VIcon.close,
            label: l10n.commonClose,
            active: true,
            onTap: () => setState(() => _picked = null),
          ),
        ] else ...[
          if (visible.isNotEmpty)
            IconOrb(
              icon: VIcon.checkbox,
              label: l10n.tasksSelect,
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus();
                setState(() => _picked = {});
              },
            ),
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
            onTap: () => showVSheet<void>(context, builder: (_) => const TaskFilterSheet()),
          ),
        ],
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
        const PageBox(child: ActiveFilters()),
        if (picked == null && filter.view != TaskView.done && filter.view != TaskView.overdue)
          PageBox(
            top: 14,
            child: QuickTaskField(
              hint: filter.view == TaskView.today ? l10n.tasksQuickAdd : l10n.tasksQuickAddAny,
              usual: _usualDay(filter.view, ref.watch(todayProvider)),
              onAdded: (draft) => _added(draft, filter.view),
              onEdit: (draft) => showTaskEditor(context, draft: draft),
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
          ..._list(context, filter, visible, order),
        // The buttons for the picked tasks float above the dock.
        if (picked != null) const SliverToBoxAdapter(child: SizedBox(height: 76)),
      ],
    );

    return PopScope(
      canPop: picked == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _picked = null);
      },
      child: Stack(
        children: [
          Positioned.fill(child: page),
          if (picked != null)
            Positioned(
              left: pageGutter(context),
              right: pageGutter(context),
              bottom: dockClearance(context) - 14,
              child: PickedTasksBar(
                onDone: chosen.any((t) => !t.isDone)
                    ? () => _withPicked(chosen, completeTasks)
                    : null,
                onMove: chosen.any((t) => !t.isDone)
                    ? () => _withPicked(chosen, moveTasks)
                    : null,
                onChange: chosen.isEmpty ? null : () => _withPicked(chosen, changeTasks),
                onDelete: chosen.isEmpty ? null : () => _withPicked(chosen, deleteTasks),
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _list(
    BuildContext context,
    TaskFilter filter,
    List<TaskItem> visible,
    TaskOrder order,
  ) {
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

    final sectioned =
        const {TaskView.today, TaskView.undated, TaskView.all}.contains(filter.view) &&
        filter.query.isEmpty;
    if (!sectioned) {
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

    final sortable = order == TaskOrder.own && _picked == null;
    final showDay = filter.view == TaskView.all;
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
        sliver: !sortable
            ? SliverList.builder(
                itemCount: open.length,
                itemBuilder: (context, i) => _row(open[i], i, showDay: showDay),
              )
            : SliverReorderableList(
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
                  child: _row(open[i], i, showDay: showDay),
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
      child: TaskTile(
        item: item,
        showDay: showDay,
        selected: _picked?.contains(item.id) ?? false,
        onSelect: _picked == null ? null : () => _pick(item.id),
      ),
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
        actionLabel: filter.hasFacets ? l10n.tasksFilterReset : null,
        onAction: filter.hasFacets ? _resetFilter : null,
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
      TaskView.undated => (
        VIcon.archive,
        l10n.tasksEmptyUndatedTitle,
        l10n.tasksEmptyUndatedMessage,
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
    final counts = TaskView.count(items, now);
    final saved = ref.watch(savedFiltersProvider);
    final chosen = saved.where((one) => filter.sameChoice(one.filter)).firstOrNull;
    void set(TaskFilter next) => ref.read(taskFilterProvider.notifier).set(next);
    String label(TaskView view) => switch (view) {
      TaskView.today => l10n.tasksViewToday,
      TaskView.upcoming => l10n.tasksViewUpcoming,
      TaskView.overdue => l10n.tasksViewOverdue,
      TaskView.undated => l10n.tasksNoDate,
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
              final n = counts[view]!;
              return VChip(
                label: n == 0 ? label(view) : '${label(view)}  ${context.fmt.number(n)}',
                selected: chosen == null && filter.view == view,
                color: view == TaskView.overdue && n > 0 ? context.colors.danger : null,
                onTap: () => set(
                  chosen == null
                      ? filter.copyWith(view: view)
                      : TaskFilter(view: view, query: filter.query),
                ),
              );
            },
          ),
        for (final one in saved)
          VChip(
            label: one.name,
            icon: VIcon.bookmark,
            selected: one == chosen,
            onTap: () => set(one.filter.copyWith(query: filter.query)),
          ),
      ],
    );
  }
}
