import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/auto_save.dart';
import '../../../core/widgets/aurora_background.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/sortable_column.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/tag_field.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';
import '../../export/presentation/save_pages.dart';
import '../../tasks/domain/task.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/note.dart';
import '../domain/rich_document.dart';
import 'note_photos.dart';
import 'rich_text_controller.dart';

class NoteEditorPage extends ConsumerWidget {
  const NoteEditorPage({super.key, this.id, this.kind = NoteKind.text});

  /// Null for a new note.
  final int? id;
  final NoteKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return NoteEditor(kind: kind);
    final notes = ref.watch(notesProvider);
    final item = notes.value?.where((n) => n.id == id).firstOrNull;
    if (item != null) return NoteEditor(key: ValueKey(id), kind: item.note.kind, item: item);
    return VPage(
      title: context.l10n.notesTitle,
      slivers: [
        PageBox(
          child: notes.hasValue
              ? EmptyState(
                  icon: VIcon.notes,
                  title: context.l10n.commonMissingTitle,
                  message: context.l10n.commonMissingMessage,
                )
              : const LoadingState(),
        ),
      ],
    );
  }
}

class NoteEditor extends ConsumerStatefulWidget {
  const NoteEditor({super.key, required this.kind, this.item});

  final NoteKind kind;
  final NoteItem? item;

  @override
  ConsumerState<NoteEditor> createState() => _NoteEditorState();
}

class _CheckField {
  _CheckField(String text, {this.done = false})
    : controller = TextEditingController(text: text);
  final TextEditingController controller;
  final focus = FocusNode();
  bool done;

  void dispose() {
    controller.dispose();
    focus.dispose();
  }
}

class _NoteEditorState extends ConsumerState<NoteEditor> with WidgetsBindingObserver {
  late final NoteRepository _repository;
  late int? _id = widget.item?.id;
  late final _title = TextEditingController(text: widget.item?.note.title ?? '');
  late final _body = RichTextController(RichDocument.decode(widget.item?.note.body ?? ''));
  final _titleFocus = FocusNode();
  final _bodyFocus = FocusNode();
  late final List<_CheckField> _checks = [
    for (final c in widget.item?.checks ?? const <NoteCheck>[])
      _CheckField(c.content, done: c.done),
    if (widget.kind == NoteKind.checklist && (widget.item?.checks.isEmpty ?? true))
      _CheckField(''),
  ];
  late int? _categoryId = widget.item?.note.categoryId;
  late Hue? _hue = widget.item?.note.hue;
  late List<String> _tags = [for (final t in widget.item?.tags ?? const <Tag>[]) t.name];
  late final _photos = [...?widget.item?.photos];

  /// Whether photos are on their way into a note without any words.
  bool _awaitsPhotos = false;
  bool _photoRemoved = false;

  late final _saver = AutoSave(capture: _capture, onChanged: _onSaveState);
  late Object _lastState;
  bool _toldFailure = false;
  bool _deleted = false;

  @override
  void initState() {
    super.initState();
    _repository = ref.read(noteRepositoryProvider);
    _lastState = _state;
    WidgetsBinding.instance.addObserver(this);
    _title.addListener(_onEdited);
    _body.addListener(_onEdited);
    for (final check in _checks) {
      check.controller.addListener(_onEdited);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) unawaited(_saver.flush());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (!_deleted) {
      final wasBlank = _draft.isBlank && _photos.isEmpty && !_awaitsPhotos;
      final stored = _saver.close();
      if (wasBlank) {
        unawaited(
          stored.then((_) async {
            if (_id != null) await _repository.delete(_id!);
          }),
        );
        // There is no note left that a photo could return to.
        if (_photoRemoved) Toasts.dismiss();
      }
    }
    _title.dispose();
    _body.dispose();
    _titleFocus.dispose();
    _bodyFocus.dispose();
    for (final check in _checks) {
      check.dispose();
    }
    super.dispose();
  }

  NoteDraft get _draft => NoteDraft(
    id: _id,
    kind: widget.kind,
    title: _title.text,
    body: widget.kind == NoteKind.text ? _body.document.encode() : '',
    plainText: widget.kind == NoteKind.text ? _body.text.trim() : '',
    categoryId: _categoryId,
    hue: _hue,
    tags: _tags,
    checks: [for (final c in _checks) NoteCheckDraft(content: c.controller.text, done: c.done)],
  );

  /// What tells whether something has changed. The body counts its changes on
  /// its own, since writing out a long text with every letter would be slow.
  Object get _state => (
    _title.text,
    _body.document.changes,
    _categoryId,
    _hue,
    _tags.join('\u0001'),
    [for (final check in _checks) '${check.done}${check.controller.text}'].join('\u0000'),
  );

  void _onEdited() {
    // Moving the cursor reaches this as well.
    final state = _state;
    if (state == _lastState) return;
    _lastState = state;
    final wasPending = _saver.pending;
    _saver.touch();
    if (!wasPending) setState(() {});
  }

  /// The first save of a new note brings its id, which the next one uses.
  Future<void> Function() _capture() {
    final draft = _draft;
    return () async {
      if (_id == null && draft.isBlank && !_awaitsPhotos) return;
      _id = await _repository.save(draft.withId(_id));
    };
  }

  void _onSaveState() {
    if (!mounted) return;
    setState(() {});
    if (_saver.failed && !_toldFailure) {
      Toasts.show(context, context.l10n.saveRetrying, icon: VIcon.alert);
    }
    _toldFailure = _saver.failed;
  }

  void _change(VoidCallback change) {
    setState(change);
    _onEdited();
  }

  Future<int?> _ensureSaved() async {
    await _saver.flush();
    return _id;
  }

  Future<void> _addPhotos() async {
    final l10n = context.l10n;
    final room = NoteItem.maxPhotos - _photos.length;
    if (room <= 0) {
      return Toasts.show(
        context,
        l10n.notesPhotosFull('${NoteItem.maxPhotos}'),
        icon: VIcon.info,
      );
    }
    FocusScope.of(context).unfocus();
    try {
      final picked = await ref.read(photoStoreProvider).pick(most: room);
      if (picked.isEmpty || !mounted) return;
      _awaitsPhotos = true;
      _saver.touch();
      await _saver.flush();
      for (final (:content, :width, :height) in picked) {
        final photo = await _repository.addPhoto(
          _id!,
          PhotoDraft(content: content, width: width, height: height),
        );
        _photos.add(photo);
        if (mounted) setState(() {});
      }
    } on Object {
      if (mounted) Toasts.show(context, l10n.notesPhotosFailed, icon: VIcon.alert);
    } finally {
      _awaitsPhotos = false;
    }
  }

  Future<void> _openPhoto(int index) async {
    FocusScope.of(context).unfocus();
    final unwanted = await showPhotos(context, [..._photos], index);
    if (unwanted == null || !mounted) return;
    final removed = await _repository.removePhoto(unwanted.id);
    _photoRemoved = true;
    if (!mounted) return;
    setState(() => _photos.removeWhere((photo) => photo.id == unwanted.id));
    if (removed == null) return;
    Toasts.show(
      context,
      context.l10n.notesPhotoRemoved,
      icon: VIcon.trash,
      actionLabel: context.l10n.commonUndo,
      onAction: () async {
        final photo = await _repository.addPhoto(unwanted.noteId, removed);
        if (!mounted) return;
        setState(() {
          _photos
            ..add(photo)
            ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
        });
      },
    );
  }

  NoteItem? get _live => ref.read(notesProvider).value?.firstWhereOrNull((n) => n.id == _id);

  Future<void> _showDetails() async {
    FocusScope.of(context).unfocus();
    await showVSheet<void>(
      context,
      builder: (context) => StatefulBuilder(
        builder: (context, refresh) {
          final l10n = context.l10n;
          void change(VoidCallback apply) {
            _change(apply);
            refresh(() {});
          }

          return VSheet(
            title: l10n.notesDetails,
            footer: VButton(
              label: l10n.commonDone,
              expand: true,
              onTap: () => Navigator.of(context).pop(),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FormGroup(
                  children: [
                    CategoryField(
                      module: CategoryModule.note,
                      categoryId: _categoryId,
                      onChanged: (id) => change(() => _categoryId = id),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                FormBlock(
                  label: l10n.notesColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlassPanel(
                        shadow: false,
                        padding: const EdgeInsets.all(10),
                        child: HuePicker(value: _hue, onChanged: (h) => change(() => _hue = h)),
                      ),
                      const SizedBox(height: 10),
                      VChip(
                        label: l10n.notesNoColor,
                        selected: _hue == null,
                        onTap: () => change(() => _hue = null),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                TagField(tags: _tags, onChanged: (tags) => change(() => _tags = tags)),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _delete() async {
    final deleted = await deleteToTrash(
      context,
      ref,
      title: context.l10n.notesDeleteTitle,
      delete: () async {
        await _saver.flush();
        await _saver.stop();
        _deleted = true;
        return _id == null ? null : await _repository.delete(_id!);
      },
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  Future<void> _toggleArchive(bool archived) async {
    final id = await _ensureSaved();
    if (id == null) return;
    await _repository.setArchived(id, archived: !archived);
    if (!mounted) return;
    Toasts.show(
      context,
      archived ? context.l10n.notesRestoredToast : context.l10n.notesArchivedToast,
      icon: VIcon.archive,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    ref.watch(notesProvider);
    final live = _live?.note;
    final pinned = live?.pinned ?? false;
    final favorite = live?.favorite ?? false;
    final archived = live?.isArchived ?? false;
    final gutter = pageGutter(context);

    final page = Stack(
      children: [
        const Positioned.fill(child: AuroraBackground()),
        Padding(
          padding: EdgeInsets.only(top: media.viewPadding.top),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(gutter - 2, 8, gutter - 2, 6),
                child: Row(
                  children: [
                    IconOrb(
                      icon: VIcon.back,
                      label: l10n.commonBack,
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SaveState(
                        saving: _saver.pending,
                        failed: _saver.failed,
                        updatedAt: live?.updatedAt,
                      ),
                    ),
                    IconOrb(
                      icon: VIcon.pin,
                      label: pinned ? l10n.notesUnpin : l10n.notesPin,
                      active: pinned,
                      onTap: () async {
                        final id = await _ensureSaved();
                        if (id != null) await _repository.setPinned(id, pinned: !pinned);
                      },
                    ),
                    const SizedBox(width: 8),
                    IconOrb(
                      icon: VIcon.star,
                      label: favorite ? l10n.notesUnfavorite : l10n.notesFavorite,
                      active: favorite,
                      onTap: () async {
                        final id = await _ensureSaved();
                        if (id != null) await _repository.setFavorite(id, favorite: !favorite);
                      },
                    ),
                    const SizedBox(width: 8),
                    IconOrb(
                      icon: VIcon.more,
                      label: l10n.commonMore,
                      onTap: () => _showMenu(archived),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsetsDirectional.fromSTEB(gutter, 10, gutter, 32),
                  children: [
                    VEditable(
                      controller: _title,
                      focusNode: _titleFocus,
                      hint: l10n.notesTitleHint,
                      style: context.text.title,
                      maxLines: null,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => widget.kind == NoteKind.text
                          ? _bodyFocus.requestFocus()
                          : _checks.firstOrNull?.focus.requestFocus(),
                    ),
                    const SizedBox(height: 14),
                    if (_photos.isNotEmpty) ...[
                      PhotoRail(photos: _photos, onOpen: _openPhoto),
                      const SizedBox(height: 14),
                    ],
                    if (widget.kind == NoteKind.text)
                      Actions(
                        // For keyboards: the field itself knows no formatting.
                        actions: {
                          UndoTextIntent: CallbackAction<UndoTextIntent>(
                            onInvoke: (_) => _body.undo(),
                          ),
                          RedoTextIntent: CallbackAction<RedoTextIntent>(
                            onInvoke: (_) => _body.redo(),
                          ),
                        },
                        child: VEditable(
                          controller: _body,
                          focusNode: _bodyFocus,
                          hint: l10n.notesBodyHint,
                          autofocus: widget.item == null,
                          style: context.text.body.copyWith(fontSize: 16, height: 1.55),
                          minLines: 14,
                          maxLines: null,
                          inputFormatters: const [BulletFormatter()],
                        ),
                      )
                    else
                      ..._checklist(context),
                  ],
                ),
              ),
              if (widget.kind == NoteKind.text)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    gutter,
                    8,
                    gutter,
                    12 + math.max(keyboard, media.viewPadding.bottom),
                  ),
                  child: _FormatBar(
                    controller: _body,
                    onToggled: _onEdited,
                    onPhoto: _addPhotos,
                  ),
                )
              else
                SizedBox(height: math.max(keyboard, media.viewPadding.bottom)),
            ],
          ),
        ),
      ],
    );
    return UnsavedGuard(canLeave: !_saver.failed, dirty: () => _saver.failed, child: page);
  }

  Future<void> _showMenu(bool archived) async {
    final l10n = context.l10n;
    final picked = await pickOption<int>(
      context,
      title: l10n.commonMore,
      options: [
        PickOption(0, l10n.notesDetails, icon: VIcon.palette),
        PickOption(4, l10n.notesPhotosAdd, icon: VIcon.photo),
        PickOption(1, archived ? l10n.notesUnarchive : l10n.notesArchive, icon: VIcon.archive),
        PickOption(3, l10n.notesSaveAs, icon: VIcon.upload),
        PickOption(2, l10n.commonDelete, icon: VIcon.trash, color: context.colors.danger),
      ],
    );
    if (!mounted) return;
    switch (picked?.value) {
      case 0:
        await _showDetails();
      case 1:
        await _toggleArchive(archived);
      case 2:
        await _delete();
      case 3:
        await _saveAsFile();
      case 4:
        await _addPhotos();
    }
  }

  Future<void> _saveAsFile() async {
    final l10n = context.l10n;
    try {
      await _ensureSaved();
      if (!mounted) return;
      final item = _live;
      await savePages(
        context,
        ref,
        name: 'vaelo-note-${ref.read(todayProvider).iso}',
        blocks: writtenPages(context, ref).notes([?item], photos: true),
      );
    } on Object {
      if (mounted) Toasts.show(context, l10n.dataErrorSave, icon: VIcon.alert);
    }
  }

  List<Widget> _checklist(BuildContext context) {
    final l10n = context.l10n;
    void addAfter(int index) {
      final field = _CheckField('')..controller.addListener(_onEdited);
      _change(() => _checks.insert(index + 1, field));
      WidgetsBinding.instance.addPostFrameCallback((_) => field.focus.requestFocus());
    }

    return [
      SortableColumn(
        items: _checks,
        onMove: (from, to) => _change(() => _checks.insert(to, _checks.removeAt(from))),
        itemBuilder: (context, index, handle) {
          final check = _checks[index];
          return Row(
            children: [
              handle,
              VCheck(
                value: check.done,
                squared: true,
                size: 24,
                label: check.controller.text,
                onChanged: (v) => _change(() => check.done = v),
              ),
              const SizedBox(width: 2),
              Expanded(
                child: VEditable(
                  controller: check.controller,
                  focusNode: check.focus,
                  hint: l10n.notesItemHint,
                  textInputAction: TextInputAction.next,
                  style: context.text.body.copyWith(
                    fontSize: 16,
                    color: check.done ? context.colors.inkFaint : null,
                    decoration: check.done ? TextDecoration.lineThrough : null,
                  ),
                  onSubmitted: (_) => addAfter(index),
                ),
              ),
              IconOrb(
                icon: VIcon.close,
                label: l10n.notesItemRemove,
                size: 36,
                quiet: true,
                onTap: () {
                  _change(() => _checks.remove(check));
                  WidgetsBinding.instance.addPostFrameCallback((_) => check.dispose());
                },
              ),
            ],
          );
        },
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          VButton(
            label: l10n.notesItemHint,
            icon: VIcon.plus,
            kind: ButtonKind.glass,
            compact: true,
            onTap: () => addAfter(_checks.length - 1),
          ),
          VButton(
            label: l10n.notesPhotosAdd,
            icon: VIcon.photo,
            kind: ButtonKind.glass,
            compact: true,
            onTap: _addPhotos,
          ),
        ],
      ),
    ];
  }
}

class _SaveState extends ConsumerWidget {
  const _SaveState({required this.saving, required this.failed, required this.updatedAt});

  final bool saving;
  final bool failed;
  final DateTime? updatedAt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final at = updatedAt;
    final text = failed
        ? l10n.saveRetrying
        : saving
        ? l10n.notesSaving
        : at == null
        ? ''
        : l10n.notesEditedAt(
            Day.of(at) == ref.watch(todayProvider)
                ? fmt.timeOf(at)
                : fmt.relative(Day.of(at), ref.watch(todayProvider)),
          );
    return AnimatedSwitcher(
      duration: Motion.quick,
      child: Align(
        key: ValueKey(text),
        alignment: AlignmentDirectional.centerStart,
        child: FitText(
          text,
          maxLines: 2,
          style: context.text.caption.copyWith(color: failed ? context.colors.danger : null),
        ),
      ),
    );
  }
}

class _FormatBar extends StatelessWidget {
  const _FormatBar({required this.controller, required this.onToggled, required this.onPhoto});

  final RichTextController controller;
  final VoidCallback onToggled;
  final VoidCallback onPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final marks = [
      (TextMark.heading, VIcon.headline, l10n.notesFormatHeading),
      (TextMark.bold, VIcon.bold, l10n.notesFormatBold),
      (TextMark.italic, VIcon.italic, l10n.notesFormatItalic),
      (TextMark.underline, VIcon.underline, l10n.notesFormatUnderline),
      (TextMark.strike, VIcon.strike, l10n.notesFormatStrike),
      (TextMark.highlight, VIcon.marker, l10n.notesFormatHighlight),
      (TextMark.quote, VIcon.quote, l10n.notesFormatQuote),
    ];
    return TextFieldTapRegion(
      child: GlassPanel(
        blur: true,
        radius: 27,
        padding: const EdgeInsets.all(6),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FormatButton(icon: VIcon.photo, label: l10n.notesPhotosAdd, onTap: onPhoto),
                  _FormatButton(
                    icon: VIcon.undo,
                    label: l10n.commonUndo,
                    onTap: controller.canUndo ? controller.undo : null,
                  ),
                  _FormatButton(
                    icon: VIcon.redo,
                    label: l10n.commonRedo,
                    onTap: controller.canRedo ? controller.redo : null,
                  ),
                  for (final (mark, icon, label) in marks)
                    _FormatButton(
                      icon: icon,
                      label: label,
                      active: controller.isActive(mark),
                      onTap: () {
                        controller.toggle(mark);
                        onToggled();
                      },
                    ),
                  _FormatButton(
                    icon: VIcon.bullets,
                    label: l10n.notesFormatBullets,
                    active: controller.inBulletLine,
                    onTap: controller.toggleBullets,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FormatButton extends StatelessWidget {
  const _FormatButton({
    required this.icon,
    required this.label,
    this.active = false,
    required this.onTap,
  });

  final VIcon icon;
  final String label;
  final bool active;

  /// Null while there is nothing to do.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2),
    child: IconOrb(
      icon: icon,
      label: label,
      size: 40,
      active: active,
      quiet: !active,
      color: onTap == null ? context.colors.inkFaint.withValues(alpha: 0.5) : null,
      onTap: onTap,
    ),
  );
}
