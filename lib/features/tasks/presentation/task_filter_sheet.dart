import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/task.dart';
import '../domain/task_filters.dart';
import 'task_labels.dart';

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => const TaskFilter();

  void set(TaskFilter filter) => state = filter;
}

final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(
  TaskFilterNotifier.new,
);

/// The filters with a name, without categories that are gone.
final savedFiltersProvider = Provider<List<SavedFilter>>((ref) {
  final saved = ref.watch(settingsProvider.select((s) => s.taskFilters));
  final known = {
    for (final category in ref.watch(categoriesOfProvider(CategoryModule.task))) category.id,
  };
  return [
    for (final SavedFilter(:name, :filter) in saved)
      SavedFilter(name, filter.copyWith(categoryIds: filter.categoryIds.intersection(known))),
  ];
});

Set<T> _toggled<T>(Set<T> all, T one) =>
    all.contains(one) ? all.difference({one}) : {...all, one};

/// What the list is narrowed down to, each to be taken away on its own.
class ActiveFilters extends ConsumerWidget {
  const ActiveFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final filter = ref.watch(taskFilterProvider);
    if (!filter.hasFacets) return const SizedBox.shrink();
    final categories = ref.watch(categoryByIdProvider);
    void set(TaskFilter next) => ref.read(taskFilterProvider.notifier).set(next);
    VChip chip(String label, TaskFilter without, {VIcon? icon, Color? color}) => VChip(
      label: label,
      icon: icon,
      color: color,
      selected: true,
      removeLabel: l10n.filterRemove(label),
      onRemove: () => set(without),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final priority in filter.priorities)
            chip(
              priorityLabel(l10n, priority),
              filter.copyWith(priorities: _toggled(filter.priorities, priority)),
              icon: VIcon.flag,
              color: priorityColor(colors, priority),
            ),
          for (final id in filter.categoryIds)
            if (categories[id] case final category?)
              chip(
                context.categoryName(category),
                filter.copyWith(categoryIds: _toggled(filter.categoryIds, id)),
                icon: VIcon.parse(category.icon),
                color: colors.hue(category.hue),
              ),
          for (final tag in filter.tags)
            chip('#$tag', filter.copyWith(tags: _toggled(filter.tags, tag))),
          LinkAction(
            label: l10n.tasksFilterReset,
            onTap: () => set(filter.bare.copyWith(query: filter.query)),
          ),
        ],
      ),
    );
  }
}

class TaskFilterSheet extends ConsumerStatefulWidget {
  const TaskFilterSheet({super.key});

  @override
  ConsumerState<TaskFilterSheet> createState() => _TaskFilterSheetState();
}

class _TaskFilterSheetState extends ConsumerState<TaskFilterSheet> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _set(TaskFilter next) => ref.read(taskFilterProvider.notifier).set(next);

  void _store(List<SavedFilter> Function(List<SavedFilter> before) change) => ref.read(
    updateSettingsProvider,
  )((s) => s.having(Setting.taskFilters, change(s.taskFilters)));

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    final filter = ref.read(taskFilterProvider).copyWith(query: '');
    _name.clear();
    FocusScope.of(context).unfocus();
    _store(
      (before) => [
        for (final saved in before)
          if (saved.name != name) saved,
        SavedFilter(name, filter),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = ref.watch(taskFilterProvider);
    final tags = ref.watch(tagsProvider).value ?? const [];
    final order = ref.watch(settingsProvider.select((s) => s.taskOrder));
    final saved = ref.watch(savedFiltersProvider);

    Widget wrap(List<Widget> chips) => Wrap(spacing: 8, children: chips);

    return VSheet(
      title: l10n.tasksFilterTitle,
      trailing: filter.hasFacets
          ? LinkAction(
              label: l10n.tasksFilterReset,
              onTap: () => _set(filter.bare.copyWith(query: filter.query)),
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
                      ref.read(updateSettingsProvider)((s) => s.having(Setting.taskOrder, o)),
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
                  selected: filter.priorities.contains(p),
                  onTap: () =>
                      _set(filter.copyWith(priorities: _toggled(filter.priorities, p))),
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
                  selected: filter.categoryIds.contains(c.id),
                  onTap: () =>
                      _set(filter.copyWith(categoryIds: _toggled(filter.categoryIds, c.id))),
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
                    selected: filter.tags.contains(tag.name),
                    onTap: () => _set(filter.copyWith(tags: _toggled(filter.tags, tag.name))),
                  ),
              ]),
            ),
          ],
          if (saved.isNotEmpty || filter.hasFacets) ...[
            const SizedBox(height: 20),
            FormBlock(
              label: l10n.tasksSavedFilters,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (saved.isNotEmpty)
                    wrap([
                      for (final one in saved)
                        VChip(
                          label: one.name,
                          selected: filter.sameChoice(one.filter),
                          onTap: () => _set(one.filter),
                          removeLabel: l10n.filterRemove(one.name),
                          onRemove: () => _store(
                            (before) => [
                              for (final other in before)
                                if (other.name != one.name) other,
                            ],
                          ),
                        ),
                    ]),
                  if (filter.hasFacets &&
                      !saved.any((one) => filter.sameChoice(one.filter))) ...[
                    if (saved.isNotEmpty) const SizedBox(height: 8),
                    VTextField(
                      controller: _name,
                      hint: l10n.tasksFilterName,
                      icon: VIcon.bookmark,
                      maxLength: 24,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _save(),
                      suffix: IconOrb(
                        icon: VIcon.plus,
                        label: l10n.commonSave,
                        size: 38,
                        onTap: _save,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
