import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/tag.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../settings/domain/app_settings.dart';

final _tagUsesProvider = StreamProvider.autoDispose<List<TagUse>>(
  (ref) => ref.watch(tagRepositoryProvider).watchUses(),
);

/// Every tag, to be renamed, merged or taken away.
class TagsPage extends ConsumerWidget {
  const TagsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final uses = ref.watch(_tagUsesProvider);
    return VPage(
      title: l10n.tagsField,
      slivers: [
        PageBox(
          top: 6,
          child: AsyncBody(
            value: uses,
            onRetry: () => ref.invalidate(_tagUsesProvider),
            builder: (context, uses) => uses.isEmpty
                ? EmptyState(
                    icon: VIcon.tag,
                    title: l10n.tagsEmptyTitle,
                    message: l10n.tagsEmptyMessage,
                  )
                : FormGroup(
                    children: [
                      for (final (:tag, :tasks, :notes) in uses)
                        FormRow(
                          icon: VIcon.tag,
                          label: '#${tag.name}',
                          detail: [
                            if (tasks > 0) l10n.tagsTasks(tasks),
                            if (notes > 0) l10n.hubNotes(notes),
                          ].join('  ·  '),
                          onTap: () => showVSheet<void>(
                            context,
                            builder: (_) => _TagSheet(
                              tag: tag,
                              others: [
                                for (final use in uses)
                                  if (use.tag.id != tag.id) use.tag,
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _TagSheet extends ConsumerStatefulWidget {
  const _TagSheet({required this.tag, required this.others});

  final Tag tag;
  final List<Tag> others;

  @override
  ConsumerState<_TagSheet> createState() => _TagSheetState();
}

class _TagSheetState extends ConsumerState<_TagSheet> with SaveOnce {
  late final _name = TextEditingController(text: widget.tag.name)
    ..addListener(() => setState(() {}));

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String get _wanted => _name.text.replaceAll('#', '').trim();

  /// The other tag that is called like this already.
  Tag? get _twin =>
      widget.others.where((other) => searchKey(other.name) == searchKey(_wanted)).firstOrNull;

  /// Saved filters know their tags by name, and go along.
  Future<void> _close(String? name) async {
    await ref.read(updateSettingsProvider)(
      (s) => s.having(Setting.taskFilters, [
        for (final saved in s.taskFilters) saved.withTag(widget.tag.name, name),
      ]),
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _save() => saveOnce(() async {
    final tags = ref.read(tagRepositoryProvider);
    if (_twin case final twin?) {
      await tags.merge(widget.tag.id, into: twin.id);
      return _close(twin.name);
    }
    await tags.rename(widget.tag.id, _wanted);
    await _close(_wanted);
  });

  Future<void> _remove() async {
    final l10n = context.l10n;
    final ok = await confirmAction(
      context,
      title: l10n.tagsRemoveTitle(widget.tag.name),
      message: l10n.tagsRemoveMessage,
      confirmLabel: l10n.commonDelete,
    );
    if (!ok) return;
    await ref.read(tagRepositoryProvider).remove(widget.tag.id);
    await _close(null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final twin = _twin;
    return VSheet(
      title: l10n.tagsEdit,
      trailing: IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _remove),
      footer: VButton(
        label: twin == null ? l10n.commonSave : l10n.tagsMerge(twin.name),
        expand: true,
        onTap: _wanted.isEmpty || _wanted == widget.tag.name ? null : _save,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VTextField(
            controller: _name,
            icon: VIcon.tag,
            maxLength: 24,
            textCapitalization: TextCapitalization.none,
            textInputAction: TextInputAction.done,
          ),
          if (twin != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 6, top: 8),
              child: Text(
                l10n.tagsMergeDetail(widget.tag.name, twin.name),
                style: context.text.caption,
              ),
            ),
        ],
      ),
    );
  }
}
