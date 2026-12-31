import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/photos.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/note.dart';

enum _NoteView { active, favorites, archived }

typedef _NoteFilter = ({_NoteView view, int? categoryId, int? tagId});

const _noFilter = (view: _NoteView.active, categoryId: null, tagId: null);

/// How the page was left, until the app is closed.
class _NoteFilterNotifier extends Notifier<_NoteFilter> {
  @override
  _NoteFilter build() => _noFilter;

  void set(_NoteFilter filter) => state = filter;
}

final _noteFilterProvider = NotifierProvider<_NoteFilterNotifier, _NoteFilter>(
  _NoteFilterNotifier.new,
);

class NotesPage extends ConsumerStatefulWidget {
  const NotesPage({super.key});

  @override
  ConsumerState<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends ConsumerState<NotesPage> {
  final _search = TextEditingController();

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

  void _set({_NoteView? view, int? categoryId, int? tagId}) =>
      ref.read(_noteFilterProvider.notifier).set((
        view: view ?? ref.read(_noteFilterProvider).view,
        categoryId: categoryId,
        tagId: tagId,
      ));

  List<NoteItem> _filter(List<NoteItem> notes, _NoteFilter filter) {
    final search = TextSearch(_search.text);
    final nameOf = ref.watch(categoryNamesProvider(context.l10n));
    return ref.watch(settingsProvider.select((s) => s.noteOrder)).arrange([
      for (final item in notes)
        if (switch (filter.view) {
              _NoteView.active => !item.note.isArchived,
              _NoteView.favorites => item.note.favorite && !item.note.isArchived,
              _NoteView.archived => item.note.isArchived,
            } &&
            (filter.categoryId == null || item.note.categoryId == filter.categoryId) &&
            (filter.tagId == null || item.tags.any((t) => t.id == filter.tagId)) &&
            search.finds(item, () => item.texts, more: nameOf(item.note.categoryId)))
          item,
    ]);
  }

  Future<void> _sort() async {
    final l10n = context.l10n;
    final picked = await pickOption<NoteOrder>(
      context,
      title: l10n.tasksSort,
      selected: ref.read(settingsProvider).noteOrder,
      options: [
        PickOption(NoteOrder.edited, l10n.notesSortEdited, icon: VIcon.pen),
        PickOption(NoteOrder.newest, l10n.tasksSortNewest, icon: VIcon.calendar),
        PickOption(NoteOrder.title, l10n.tasksSortTitle, icon: VIcon.notes),
      ],
    );
    if (picked?.value case final order?) {
      await ref.read(updateSettingsProvider)((s) => s.having(Setting.noteOrder, order));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final notes = ref.watch(notesProvider);
    final all = notes.value ?? const <NoteItem>[];
    final usedTags = {
      for (final n in all)
        for (final t in n.tags) t.id: t.name,
    };
    final categories = ref.watch(categoriesOfProvider(CategoryModule.note));
    final left = ref.watch(_noteFilterProvider);
    // What it was filtered by may be gone by now.
    final (:view, :categoryId, :tagId) = (
      view: left.view,
      categoryId: categories.any((c) => c.id == left.categoryId) ? left.categoryId : null,
      tagId: usedTags.containsKey(left.tagId) ? left.tagId : null,
    );
    final visible = _filter(all, (view: view, categoryId: categoryId, tagId: tagId));
    final pinned = visible.where((n) => n.note.pinned).toList();
    final others = visible.where((n) => !n.note.pinned).toList();

    return VPage(
      title: l10n.notesTitle,
      wide: true,
      actions: [
        IconOrb(
          icon: VIcon.checkbox,
          label: l10n.notesNewChecklist,
          onTap: () => context.push('/notes/new?kind=checklist'),
        ),
        IconOrb(
          icon: VIcon.plus,
          label: l10n.notesNew,
          onTap: () => context.push('/notes/new'),
        ),
      ],
      slivers: [
        PageBox(
          top: 4,
          slim: true,
          child: VTextField(
            controller: _search,
            hint: l10n.notesSearchHint,
            icon: VIcon.search,
            textCapitalization: TextCapitalization.none,
            suffix: all.length < 2
                ? null
                : IconOrb(
                    icon: VIcon.filter,
                    label: l10n.tasksSort,
                    size: 38,
                    quiet: true,
                    onTap: _sort,
                  ),
          ),
        ),
        PageBox(
          top: 12,
          slim: true,
          child: SegmentedGlass(
            value: view,
            onChanged: (v) => _set(view: v, categoryId: categoryId, tagId: tagId),
            segments: [
              Segment(_NoteView.active, l10n.notesActive),
              Segment(_NoteView.favorites, l10n.notesFavorites),
              Segment(_NoteView.archived, l10n.notesArchived),
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          sliver: SliverToBoxAdapter(
            child: Builder(
              builder: (context) => ChipRail(
                padding: pageGutter(context),
                children: [
                  for (final c in categories)
                    VChip(
                      label: context.categoryName(c),
                      icon: VIcon.parse(c.icon),
                      color: context.colors.hue(c.hue),
                      selected: categoryId == c.id,
                      onTap: () =>
                          _set(categoryId: categoryId == c.id ? null : c.id, tagId: tagId),
                    ),
                  for (final MapEntry(key: id, value: name) in usedTags.entries)
                    VChip(
                      label: '#$name',
                      selected: tagId == id,
                      onTap: () => _set(categoryId: categoryId, tagId: tagId == id ? null : id),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (!notes.hasValue)
          PageBox(
            child: AsyncBody(
              value: notes,
              onRetry: () => ref.invalidate(notesProvider),
              builder: (_, _) => const SizedBox.shrink(),
            ),
          )
        else if (visible.isEmpty)
          PageBox(child: _empty(context, (view: view, categoryId: categoryId, tagId: tagId)))
        else ...[
          if (pinned.isNotEmpty) ...[
            PageBox(child: SectionHeader(title: l10n.notesPinned, top: 0)),
            _NoteColumns(notes: pinned),
          ],
          if (others.isNotEmpty) ...[
            if (pinned.isNotEmpty)
              PageBox(child: SectionHeader(title: l10n.notesOthers, top: 8)),
            _NoteColumns(notes: others),
          ],
        ],
      ],
    );
  }

  Widget _empty(BuildContext context, _NoteFilter filter) {
    final l10n = context.l10n;
    if (_search.text.trim().isNotEmpty || filter.categoryId != null || filter.tagId != null) {
      return EmptyState(
        icon: VIcon.search,
        title: l10n.commonNoResults,
        message: l10n.commonNoResultsMessage,
        actionLabel: l10n.tasksFilterReset,
        onAction: () {
          _search.clear();
          _set();
        },
      );
    }
    return switch (filter.view) {
      _NoteView.active => EmptyState(
        icon: VIcon.notes,
        title: l10n.notesEmptyTitle,
        message: l10n.notesEmptyMessage,
        actionLabel: l10n.notesNew,
        onAction: () => context.push('/notes/new'),
      ),
      _NoteView.favorites => EmptyState(
        icon: VIcon.star,
        title: l10n.notesEmptyFavorites,
        message: l10n.notesEmptyFavoritesMessage,
      ),
      _NoteView.archived => EmptyState(
        icon: VIcon.archive,
        title: l10n.notesEmptyArchive,
        message: l10n.notesEmptyArchiveMessage,
      ),
    };
  }
}

/// Columns of cards with their natural heights, built lazily. There are two,
/// or more where there is room.
class _NoteColumns extends StatelessWidget {
  const _NoteColumns({required this.notes});

  final List<NoteItem> notes;

  static double _weight(NoteItem item) =>
      64 +
      (item.photos.isEmpty ? 0 : 160 / NoteCard.photoAspect(item.photos.first)) +
      item.note.title.length * 0.6 +
      item.note.plainText.length.clamp(0, 160) * 0.7 +
      item.checks.length.clamp(0, NoteCard.mostChecks) * 48 +
      (item.tags.isEmpty ? 0 : 22);

  @override
  Widget build(BuildContext context) {
    final room = MediaQuery.sizeOf(context).width - 2 * pageGutter(context);
    final count = hasColumns(context) ? (room / 270).floor() : 2;
    final columns = [for (var i = 0; i < count; i++) <NoteItem>[]];
    final heights = [for (var i = 0; i < count; i++) 0.0];
    for (final note in notes) {
      final target = heights.indexOf(heights.reduce(math.min));
      columns[target].add(note);
      heights[target] += _weight(note);
    }
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: pageGutter(context) - 5),
      sliver: SliverCrossAxisGroup(
        slivers: [
          for (final column in columns)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              sliver: SliverList.builder(
                itemCount: column.length,
                itemBuilder: (context, i) => Padding(
                  key: ValueKey(column[i].id),
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Entrance(
                    index: i,
                    child: NoteCard(item: column[i]),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class NoteCard extends ConsumerWidget {
  const NoteCard({super.key, required this.item});

  static const mostChecks = 4;
  static const _side = 15.0;

  final NoteItem item;

  /// A very tall or wide photo would not leave a good card.
  static double photoAspect(NotePhoto photo) => photo.aspect.clamp(0.8, 2);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = context.l10n;
    final note = item.note;
    final category = ref.watch(categoryByIdProvider)[note.categoryId];
    final hue = note.hue ?? category?.hue;
    final open = item.checks.where((c) => !c.done).toList();
    final preview = [...open, ...item.checks.where((c) => c.done)].take(mostChecks);
    final photo = item.photos.firstOrNull;

    return GlassPanel(
      radius: 22,
      padding: EdgeInsets.zero,
      tint: hue == null ? null : colors.hue(hue),
      onTap: () => context.push('/notes/${note.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (photo != null) _photo(context, photo),
          Padding(
            padding: const EdgeInsets.fromLTRB(_side, _side, _side, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: FitText.words(
                        note.title.isEmpty && note.plainText.isEmpty && item.checks.isEmpty
                            ? l10n.notesUntitled
                            : note.title,
                        maxLines: 2,
                        style: context.text.bodyStrong,
                      ),
                    ),
                    if (note.favorite)
                      VIconView(
                        VIcon.star,
                        size: 15,
                        color: colors.warning,
                        semanticLabel: l10n.notesFavorites,
                      ),
                    if (note.pinned)
                      VIconView(
                        VIcon.pin,
                        size: 15,
                        color: colors.inkSoft,
                        semanticLabel: l10n.notesPinned,
                      ),
                  ],
                ),
                if (note.plainText.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Text(
                    note.plainText,
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.caption,
                  ),
                ],
              ],
            ),
          ),
          if (item.checks.isNotEmpty) ...[
            for (final check in preview)
              _CheckRow(key: ValueKey(check.id), check: check, side: _side),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: _side),
              child: Text(
                l10n.notesChecklistProgress(
                  '${item.checks.length - open.length}',
                  '${item.checks.length}',
                ),
                style: context.text.micro,
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(_side, 9, _side, _side),
            child: FitText(
              [
                context.fmt.relative(Day.of(note.updatedAt), ref.watch(todayProvider)),
                for (final tag in item.tags.take(2)) '#${tag.name}',
              ].join('  '),
              smallest: 10,
              style: context.text.micro.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _photo(BuildContext context, NotePhoto photo) => ClipRRect(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
    child: AspectRatio(
      aspectRatio: photoAspect(photo),
      child: Stack(
        fit: StackFit.expand,
        children: [
          PhotoView(photo),
          if (item.photos.length > 1)
            PositionedDirectional(
              end: 8,
              bottom: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0x99000000),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  child: Text(
                    '+${context.fmt.number(item.photos.length - 1)}',
                    style: context.text.micro.copyWith(color: const Color(0xFFFFFFFF)),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

/// An item of a checklist that can be ticked off without opening the note.
class _CheckRow extends ConsumerWidget {
  const _CheckRow({super.key, required this.check, required this.side});

  final NoteCheck check;
  final double side;

  static const _box = 20.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Padding(
    // The box lines up with the text above, while a finger has more room.
    padding: EdgeInsetsDirectional.only(
      start: math.max(0, side - (touchSize - _box) / 2),
      end: side,
    ),
    child: Row(
      children: [
        VCheck(
          value: check.done,
          squared: true,
          size: _box,
          label: check.content,
          onChanged: (done) =>
              unawaited(ref.read(noteRepositoryProvider).setCheckDone(check.id, done: done)),
        ),
        Expanded(
          child: ExcludeSemantics(
            child: FitText.words(
              check.content,
              maxLines: 2,
              style: context.text.caption.copyWith(
                color: check.done ? context.colors.inkFaint : null,
                decoration: check.done ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
