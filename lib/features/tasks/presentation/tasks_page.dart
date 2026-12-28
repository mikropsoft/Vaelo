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
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../domain/quick_task.dart';
import '../domain/task.dart';
import '../domain/task_filters.dart';
import 'task_actions.dart';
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

  /// Words of the quick field that look like a day but belong to the title.
  String? _notDay;

  /// Order while a drag is being saved, so the row does not jump back.
  List<int>? _pendingOrder;

  /// The tasks picked to do something with together. Null while not picking.
  Set<int>? _picked;

  @override
  void dispose() {
    _search.dispose();
    _quick.dispose();
    _quickFocus.dispose();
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

  QuickTask _readQuick() => QuickTask.read(
    _quick.text,
    words: ref.read(dayWordsProvider),
    today: ref.read(todayProvider),
    notDay: _notDay,
  );

  void _clearQuick() {
    _quick.clear();
    _notDay = null;
  }

  /// The task that the quick field describes.
  TaskDraft _quickDraft(TaskView view) {
    final quick = _readQuick();
    final today = ref.read(todayProvider);
    return TaskDraft(
      title: quick.title,
      priority: quick.priority,
      dueDay:
          quick.day ??
          switch (view) {
            TaskView.today => today,
            TaskView.upcoming => today.addDays(1),
            _ => quick.minutes == null ? null : quick.dayAfter(ref.read(nowProvider)),
          },
      dueMinutes: quick.minutes,
      tags: quick.tags,
    );
  }

  Future<void> _quickAdd(TaskView view) async {
    final draft = _quickDraft(view);
    if (draft.title.isEmpty) return _quickEdit(view);
    _clearQuick();
    await ref.read(taskRepositoryProvider).save(draft);
    if (!mounted) return;
    _quickFocus.requestFocus();
    final today = ref.read(todayProvider);
    final day = draft.dueDay;
    final hidden = switch (view) {
      TaskView.today => day != today,
      TaskView.upcoming => day == today,
      _ => false,
    };
    if (day == null || !hidden) return;
    Toasts.show(
      context,
      context.l10n.tasksQuickAdded(context.fmt.relative(day, today)),
      icon: VIcon.calendar,
    );
  }

  Future<void> _quickEdit(TaskView view) async {
    final draft = _quickDraft(view);
    _clearQuick();
    await showTaskEditor(context, draft: draft);
  }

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
            onTap: () => showVSheet<void>(context, builder: (_) => const _FilterSheet()),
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
        if (picked == null && filter.view != TaskView.done && filter.view != TaskView.overdue)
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
                onTap: () => _quickEdit(filter.view),
              ),
            ),
          ),
        if (picked == null && filter.view != TaskView.done && filter.view != TaskView.overdue)
          PageBox(
            child: ListenableBuilder(
              listenable: Listenable.merge([_quick, _quickFocus]),
              builder: (context, _) => AnimatedSize(
                duration: Motion.quick,
                curve: Motion.ease,
                alignment: AlignmentDirectional.topStart,
                child: _quickFocus.hasFocus
                    ? _QuickPreview(
                        line: _quick.text,
                        draft: _quickDraft(filter.view),
                        onNoDay: switch (_readQuick().dayText) {
                          null => null,
                          final text => () => setState(() => _notDay = text),
                        },
                      )
                    : const SizedBox(width: double.infinity),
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
              child: _PickedBar(
                onDone: chosen.any((t) => !t.isDone)
                    ? () => _withPicked(chosen, completeTasks)
                    : null,
                onMove: chosen.any((t) => !t.isDone)
                    ? () => _withPicked(chosen, moveTasks)
                    : null,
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
        (filter.view == TaskView.today || filter.view == TaskView.all) && filter.query.isEmpty;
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

/// What Vaelo has read out of the quick field, or how to write it.
class _QuickPreview extends ConsumerWidget {
  const _QuickPreview({required this.line, required this.draft, required this.onNoDay});

  final String line;
  final TaskDraft draft;

  /// Says that no day was meant. Null if the line has none.
  final VoidCallback? onNoDay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final chips = [
      if (draft.dueMinutes != null || onNoDay != null)
        VChip(
          label: switch ((
            fmt.relative(draft.dueDay!, ref.watch(todayProvider)),
            draft.dueMinutes,
          )) {
            (final day, final minutes?) => l10n.dayAtTime(day, fmt.time(minutes)),
            (final day, _) => day,
          },
          icon: draft.dueMinutes == null ? VIcon.calendar : VIcon.clock,
          selected: true,
          onRemove: onNoDay,
          removeLabel: l10n.tasksNoDate,
        ),
      if (draft.priority != TaskPriority.none)
        VChip(
          label: priorityLabel(l10n, draft.priority),
          icon: VIcon.flag,
          color: priorityColor(colors, draft.priority),
          selected: true,
        ),
      for (final tag in draft.tags) VChip(label: '#$tag', selected: true),
    ];
    if (line.trim().isNotEmpty && chips.isEmpty) return const SizedBox(width: double.infinity);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
      child: SizedBox(
        width: double.infinity,
        child: line.trim().isEmpty
            ? Text(l10n.tasksQuickHelp(fmt.time(18 * 60 + 30)), style: context.text.caption)
            : TextFieldTapRegion(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: chips,
                ),
              ),
      ),
    );
  }
}

/// What to do with the picked tasks.
class _PickedBar extends StatelessWidget {
  const _PickedBar({required this.onDone, required this.onMove, required this.onDelete});

  final VoidCallback? onDone;
  final VoidCallback? onMove;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    // The words stand under the icons, where long ones have the most room.
    Widget action(VIcon icon, String label, VoidCallback? onTap, {bool danger = false}) {
      final ink = danger ? colors.danger : colors.ink;
      return Expanded(
        child: Pressable(
          onTap: onTap,
          semanticLabel: label,
          excludeChildSemantics: true,
          radius: 24,
          child: AnimatedOpacity(
            opacity: onTap == null ? 0.4 : 1,
            duration: Motion.quick,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: context.roomy(56)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    VIconView(icon, size: 20, color: ink),
                    const SizedBox(height: 4),
                    FitText(label, style: context.text.label.copyWith(color: ink)),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return GlassPanel(
      blur: true,
      fill: context.colors.sheet,
      radius: 32,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          action(VIcon.check, l10n.commonDone, onDone),
          action(VIcon.calendar, l10n.tasksMove, onMove),
          action(VIcon.trash, l10n.commonDelete, onDelete, danger: true),
        ],
      ),
    );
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
              final n = counts[view]!;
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
    final order = ref.watch(settingsProvider.select((s) => s.taskOrder));
    void set(TaskFilter next) => ref.read(taskFilterProvider.notifier).set(next);

    Widget wrap(List<Widget> chips) => Wrap(spacing: 8, children: chips);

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
            label: l10n.tasksSort,
            child: wrap([
              for (final o in TaskOrder.values)
                VChip(
                  label: taskOrderLabel(l10n, o),
                  selected: order == o,
                  onTap: () =>
                      ref.read(updateSettingsProvider)((s) => s.copyWith(taskOrder: o)),
                ),
            ]),
          ),
          const SizedBox(height: 20),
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
