import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import 'trash_actions.dart';

({VIcon icon, String label}) trashKindInfo(AppLocalizations l10n, TrashKind kind) =>
    switch (kind) {
      TrashKind.task => (icon: VIcon.tasks, label: l10n.tasksDetail),
      TrashKind.habit => (icon: VIcon.habits, label: l10n.habitsDetail),
      TrashKind.goal => (icon: VIcon.goals, label: l10n.goalsDetail),
      TrashKind.note => (icon: VIcon.notes, label: l10n.dashQuickNote),
      TrashKind.event ||
      TrashKind.eventDate => (icon: VIcon.calendar, label: l10n.dashQuickEvent),
      TrashKind.entry => (icon: VIcon.wallet, label: l10n.moduleFinance),
      TrashKind.subscription => (icon: VIcon.repeat, label: l10n.subsTitle),
      TrashKind.journal => (icon: VIcon.journal, label: l10n.moduleJournal),
      TrashKind.focus => (icon: VIcon.focus, label: l10n.moduleFocus),
      TrashKind.intention => (icon: VIcon.review, label: l10n.reviewIntention),
      TrashKind.category => (icon: VIcon.tag, label: l10n.categoryField),
      TrashKind.account => (icon: VIcon.bank, label: l10n.accountsField),
      TrashKind.transfer => (icon: VIcon.transfer, label: l10n.transfersTitle),
    };

/// Journal entries and focus sessions have no name, only a day.
String trashTitle(Formats fmt, TrashItem item) => switch (Day.tryParse(item.title)) {
  final day? => fmt.date(day),
  null => item.title,
};

/// Everything deleted in the last weeks, ready to come back.
class TrashPage extends ConsumerStatefulWidget {
  const TrashPage({super.key});

  @override
  ConsumerState<TrashPage> createState() => _TrashPageState();
}

class _TrashPageState extends ConsumerState<TrashPage> {
  /// Less than this can be seen at a glance.
  static const _many = 6;

  final _query = TextEditingController();
  TrashKind? _kind;

  @override
  void initState() {
    super.initState();
    _query.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _empty() async {
    final l10n = context.l10n;
    final ok = await confirmAction(
      context,
      title: l10n.trashEmptyAction,
      message: l10n.dataResetAgainMessage,
      confirmLabel: l10n.commonDelete,
    );
    if (ok) await ref.read(trashRepositoryProvider).empty();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final trash = ref.watch(trashProvider);
    final items = trash.value ?? const <TrashItem>[];
    final kinds = {
      for (final kind in TrashKind.values)
        if (items.any((item) => item.kind == kind)) kind,
    };
    final kind = kinds.contains(_kind) ? _kind : null;
    final search = TextSearch(_query.text);
    final found = [
      for (final item in items)
        if ((kind == null || item.kind == kind) &&
            search.matches(trashTitle(context.fmt, item)))
          item,
    ];
    return VPage(
      title: l10n.trashTitle,
      actions: [
        if (items.isNotEmpty)
          IconOrb(icon: VIcon.trash, label: l10n.trashEmptyAction, onTap: _empty),
      ],
      slivers: [
        if (items.isEmpty)
          PageBox(
            child: AsyncBody(
              value: trash,
              onRetry: () => ref.invalidate(trashProvider),
              builder: (context, _) => EmptyState(
                icon: VIcon.trash,
                title: l10n.trashEmptyTitle,
                message: l10n.trashEmptyMessage(TrashItem.keepDays),
              ),
            ),
          )
        else ...[
          if (items.length >= _many) ...[
            PageBox(
              top: 4,
              child: VTextField(
                controller: _query,
                hint: l10n.commonSearch,
                icon: VIcon.search,
                textCapitalization: TextCapitalization.none,
              ),
            ),
            if (kinds.length > 1)
              SliverPadding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                sliver: SliverToBoxAdapter(
                  child: Builder(
                    builder: (context) => ChipRail(
                      padding: pageGutter(context),
                      children: [
                        for (final one in kinds)
                          VChip(
                            label: trashKindInfo(l10n, one).label,
                            icon: trashKindInfo(l10n, one).icon,
                            selected: kind == one,
                            onTap: () => setState(() => _kind = kind == one ? null : one),
                          ),
                      ],
                    ),
                  ),
                ),
              )
            else
              const PageBox(child: SizedBox(height: 14)),
          ],
          if (found.isEmpty)
            PageBox(
              child: EmptyState(
                icon: VIcon.search,
                title: l10n.commonNoResults,
                message: l10n.commonNoResultsMessage,
              ),
            ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
            sliver: SliverList.builder(
              itemCount: found.length,
              itemBuilder: (context, i) => Padding(
                key: ValueKey(found[i].id),
                padding: const EdgeInsets.only(bottom: 10),
                child: Entrance(
                  index: i,
                  child: _TrashTile(item: found[i]),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _TrashTile extends ConsumerWidget {
  const _TrashTile({required this.item});

  final TrashItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final info = trashKindInfo(l10n, item.kind);
    final title = trashTitle(fmt, item);
    final deleted = fmt.relative(Day.of(item.deletedAt), ref.watch(todayProvider));
    return GlassPanel(
      radius: 22,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 8, 10),
      child: Row(
        children: [
          VIconView(info.icon, size: 21, color: context.colors.inkSoft),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FitText.words(
                  title.isEmpty ? info.label : title,
                  maxLines: 3,
                  style: context.text.bodyStrong,
                ),
                Text(
                  [
                    if (title.isNotEmpty) info.label,
                    l10n.trashDeletedOn(deleted),
                  ].join('  ·  '),
                  style: context.text.caption,
                ),
              ],
            ),
          ),
          IconOrb(
            icon: VIcon.repeat,
            label: '${l10n.habitsRestore}: ${title.isEmpty ? info.label : title}',
            size: 42,
            quiet: true,
            onTap: () => restoreFromTrash(context, ref, item),
          ),
        ],
      ),
    );
  }
}
