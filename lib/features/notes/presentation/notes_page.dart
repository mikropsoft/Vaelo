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
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../domain/note.dart';

enum _NoteView { active, favorites, archived }

class NotesPage extends ConsumerStatefulWidget {
  const NotesPage({super.key});

  @override
  ConsumerState<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends ConsumerState<NotesPage> {
  final _search = TextEditingController();
  _NoteView _view = _NoteView.active;
  int? _categoryId;
  int? _tagId;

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

  List<NoteItem> _filter(List<NoteItem> notes) {
    final search = TextSearch(_search.text);
    final nameOf = ref.watch(categoryNamesProvider(context.l10n));
    return [
      for (final item in notes)
        if (switch (_view) {
              _NoteView.active => !item.note.isArchived,
              _NoteView.favorites => item.note.favorite && !item.note.isArchived,
              _NoteView.archived => item.note.isArchived,
            } &&
            (_categoryId == null || item.note.categoryId == _categoryId) &&
            (_tagId == null || item.tags.any((t) => t.id == _tagId)) &&
            search.finds(item, () => item.texts, more: nameOf(item.note.categoryId)))
          item,
    ];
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
    final visible = _filter(all);
    final pinned = visible.where((n) => n.note.pinned).toList();
    final others = visible.where((n) => !n.note.pinned).toList();

    return VPage(
      title: l10n.notesTitle,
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
          child: VTextField(
            controller: _search,
            hint: l10n.notesSearchHint,
            icon: VIcon.search,
            textCapitalization: TextCapitalization.none,
          ),
        ),
        PageBox(
          top: 12,
          child: SegmentedGlass(
            value: _view,
            onChanged: (v) => setState(() => _view = v),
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
            child: ChipRail(
              padding: pageGutter(context),
              children: [
                for (final c in ref.watch(categoriesOfProvider(CategoryModule.note)))
                  VChip(
                    label: context.categoryName(c),
                    icon: VIcon.parse(c.icon),
                    color: context.colors.hue(c.hue),
                    selected: _categoryId == c.id,
                    onTap: () =>
                        setState(() => _categoryId = _categoryId == c.id ? null : c.id),
                  ),
                for (final MapEntry(key: id, value: name) in usedTags.entries)
                  VChip(
                    label: '#$name',
                    selected: _tagId == id,
                    onTap: () => setState(() => _tagId = _tagId == id ? null : id),
                  ),
              ],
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
          PageBox(child: _empty(context, all.isEmpty))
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

  Widget _empty(BuildContext context, bool noNotes) {
    final l10n = context.l10n;
    if (_search.text.trim().isNotEmpty || _categoryId != null || _tagId != null) {
      return EmptyState(
        icon: VIcon.search,
        title: l10n.commonNoResults,
        message: l10n.commonNoResultsMessage,
      );
    }
    return switch (_view) {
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

/// Two columns of cards with their natural heights, built lazily.
class _NoteColumns extends StatelessWidget {
  const _NoteColumns({required this.notes});

  final List<NoteItem> notes;

  static double _weight(NoteItem item) =>
      64 +
      item.note.title.length * 0.6 +
      item.note.plainText.length.clamp(0, 160) * 0.7 +
      item.checks.length.clamp(0, 5) * 24 +
      (item.tags.isEmpty ? 0 : 22);

  @override
  Widget build(BuildContext context) {
    final columns = [<NoteItem>[], <NoteItem>[]];
    final heights = [0.0, 0.0];
    for (final note in notes) {
      final target = heights[0] <= heights[1] ? 0 : 1;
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

  final NoteItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = context.l10n;
    final note = item.note;
    final category = ref.watch(categoryByIdProvider)[note.categoryId];
    final hue = note.hue ?? category?.hue;
    final open = item.checks.where((c) => !c.done).toList();
    final preview = [...open, ...item.checks.where((c) => c.done)].take(5);

    return GlassPanel(
      radius: 22,
      padding: const EdgeInsets.all(15),
      tint: hue == null ? null : colors.hue(hue),
      onTap: () => context.push('/notes/${note.id}'),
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
              if (note.favorite) VIconView(VIcon.star, size: 15, color: colors.warning),
              if (note.pinned) VIconView(VIcon.pin, size: 15, color: colors.inkSoft),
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
          if (item.checks.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final check in preview)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    VIconView(
                      check.done ? VIcon.check : VIcon.minus,
                      size: 13,
                      color: check.done ? colors.success : colors.inkFaint,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: FitText.words(
                        check.content,
                        maxLines: 1,
                        style: context.text.caption.copyWith(
                          color: check.done ? colors.inkFaint : null,
                          decoration: check.done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              l10n.notesChecklistProgress(
                '${item.checks.length - open.length}',
                '${item.checks.length}',
              ),
              style: context.text.micro,
            ),
          ],
          const SizedBox(height: 9),
          FitText(
            [
              context.fmt.relative(Day.of(note.updatedAt), ref.watch(todayProvider)),
              for (final tag in item.tags.take(2)) '#${tag.name}',
            ].join('  '),
            smallest: 10,
            style: context.text.micro.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
