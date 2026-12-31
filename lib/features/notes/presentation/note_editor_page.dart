import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/hue.dart';
import '../../../core/domain/lost_text.dart';
import '../../../core/domain/tag.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/auto_save.dart';
import '../../../core/utils/error_log.dart';
import '../../../core/widgets/aurora_background.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/photos.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../export/presentation/save_pages.dart';
import '../../settings/domain/app_settings.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_editor.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/note.dart';
import '../domain/rich_document.dart';
import 'note_checklist.dart';
import 'note_details_sheet.dart';
import 'note_format_bar.dart';
import 'note_links.dart';
import 'rich_text_controller.dart';
import 'save_state.dart';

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

class _NoteEditorState extends ConsumerState<NoteEditor> with WidgetsBindingObserver {
  late final NoteRepository _repository;
  late int? _id = widget.item?.id;
  late NoteKind _kind = widget.kind;
  late final _title = TextEditingController(text: widget.item?.note.title ?? '');
  late final _body = RichTextController(RichDocument.decode(widget.item?.note.body ?? ''));
  final _titleFocus = FocusNode();
  final _bodyFocus = FocusNode();
  late final List<CheckField> _checks = [
    for (final c in widget.item?.checks ?? const <NoteCheck>[])
      CheckField(c.content, done: c.done),
    if (widget.kind == NoteKind.checklist && (widget.item?.checks.isEmpty ?? true))
      CheckField(''),
  ];
  late int? _categoryId = widget.item?.note.categoryId;
  late Hue? _hue = widget.item?.note.hue;
  late List<String> _tags = [for (final t in widget.item?.tags ?? const <Tag>[]) t.name];
  late final _photos = [...?widget.item?.photos];

  /// Whether photos are on their way into a note without any words.
  bool _awaitsPhotos = false;
  bool _photoRemoved = false;

  late final AutoSave _saver;
  late Object _lastState;
  bool _toldFailure = false;
  bool _deleted = false;

  @override
  void initState() {
    super.initState();
    _repository = ref.read(noteRepositoryProvider);
    _saver = AutoSave(
      capture: _capture,
      onChanged: _onSaveState,
      onLost: ref.read(unsavedTextsProvider).keep,
    );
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
    kind: _kind,
    title: _title.text,
    body: _kind == NoteKind.text ? _body.document.encode() : '',
    plainText: _kind == NoteKind.text ? _body.text.trim() : '',
    categoryId: _categoryId,
    hue: _hue,
    tags: _tags,
    checks: _written,
  );

  /// What tells whether something has changed. The body counts its changes on
  /// its own, since writing out a long text with every letter would be slow.
  Object get _state => (
    _kind,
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
  Unsaved _capture() {
    final draft = _draft;
    return (
      write: () async {
        if (_id == null && draft.isBlank && !_awaitsPhotos) return;
        _id = await _repository.save(draft.withId(_id));
      },
      text: LostText(title: draft.title, text: draft.wholeText),
    );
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
    final picked = await takePhotos(
      context,
      ref,
      has: _photos.length,
      most: NoteItem.maxPhotos,
    );
    if (picked.isEmpty || !mounted) return;
    try {
      _awaitsPhotos = true;
      _saver.touch();
      await _saver.flush();
      for (final photo in picked) {
        _photos.add(await _repository.addPhoto(_id!, photo));
        if (mounted) setState(() {});
      }
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'adding photos');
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
      builder: (_) => NoteDetailsSheet(
        details: (categoryId: _categoryId, hue: _hue, tags: _tags),
        onChanged: (details) => _change(() {
          _categoryId = details.categoryId;
          _hue = details.hue;
          _tags = details.tags;
        }),
      ),
    );
  }

  /// Lines become items and the other way round. The letters stay the same,
  /// but a list has no formatting.
  void _switchKind() {
    final (kind, body, checks) = (_kind, _body.document.encode(), _written);
    FocusScope.of(context).unfocus();
    _change(() {
      if (kind == NoteKind.text) {
        _showChecks(checksOf(_body.document));
        if (_checks.isEmpty) _checks.add(_newCheck(''));
        _kind = NoteKind.checklist;
      } else {
        _body.show(documentOf(checks));
        _showChecks(const []);
        _kind = NoteKind.text;
      }
    });
    Toasts.show(
      context,
      kind == NoteKind.text ? context.l10n.notesNowChecklist : context.l10n.notesNowText,
      icon: kind == NoteKind.text ? VIcon.checkbox : VIcon.notes,
      actionLabel: context.l10n.commonUndo,
      onAction: () {
        if (!mounted) return;
        _change(() {
          _kind = kind;
          _showChecks(checks);
          _body.show(RichDocument.decode(body));
        });
      },
    );
  }

  CheckField _newCheck(String text, {bool done = false}) =>
      CheckField(text, done: done)..controller.addListener(_onEdited);

  List<NoteCheckDraft> get _written => [
    for (final check in _checks)
      NoteCheckDraft(content: check.controller.text, done: check.done),
  ];

  void _showChecks(List<NoteCheckDraft> checks) {
    _letGo([..._checks]);
    _checks
      ..clear()
      ..addAll([for (final check in checks) _newCheck(check.content, done: check.done)]);
  }

  /// Their fields are on the screen until the next frame.
  void _letGo(List<CheckField> checks) => WidgetsBinding.instance.addPostFrameCallback((_) {
    for (final check in checks) {
      check.dispose();
    }
  });

  Future<void> _duplicate() async {
    final id = await _ensureSaved();
    if (id == null || !mounted) return;
    final router = GoRouter.of(context);
    final copy = await _repository.duplicate(id);
    if (copy != null && mounted) unawaited(router.pushReplacement('/notes/$copy'));
  }

  /// Makes a task of the whole note, or one of each item the user picks.
  Future<void> _makeTasks() async {
    final l10n = context.l10n;
    final open = [
      for (final check in _draft.checks)
        if (!check.done && check.content.trim().isNotEmpty) check.content.trim(),
    ];
    if (_kind == NoteKind.text) {
      final item = NoteItem(note: _live!.note);
      await showTaskEditor(
        context,
        draft: TaskDraft(
          title: item.label.characters.take(160).string,
          description: item.note.title.isEmpty ? '' : item.note.plainText,
          tags: _tags,
        ),
      );
      return;
    }
    if (open.isEmpty) return Toasts.show(context, l10n.notesNoOpenItems, icon: VIcon.info);
    final picked = await pickOptions<int>(
      context,
      title: l10n.notesMakeTasks,
      most: open.length,
      selected: const {},
      options: [for (final (index, text) in open.indexed) PickOption(index, text)],
    );
    if (picked == null || picked.isEmpty || !mounted) return;
    final tasks = ref.read(taskRepositoryProvider);
    for (final (index, text) in open.indexed) {
      if (picked.contains(index)) await tasks.save(TaskDraft(title: text, tags: _tags));
    }
    if (mounted) {
      Toasts.show(context, l10n.notesTasksMade(picked.length), icon: VIcon.tasks);
    }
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
                      child: SaveState(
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
                      onSubmitted: (_) => _kind == NoteKind.text
                          ? _bodyFocus.requestFocus()
                          : _checks.firstOrNull?.focus.requestFocus(),
                    ),
                    const SizedBox(height: 14),
                    if (_photos.isNotEmpty) ...[
                      PhotoRail(photos: _photos, onOpen: _openPhoto),
                      const SizedBox(height: 14),
                    ],
                    if (_kind == NoteKind.text)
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
                      NoteChecklist(
                        checks: _checks,
                        doneLast: ref.watch(settingsProvider.select((s) => s.checksDoneLast)),
                        onAdd: _addCheck,
                        onRemove: _removeChecks,
                        onChange: _change,
                        onPhoto: _addPhotos,
                      ),
                    NoteLinks(
                      key: ValueKey((_kind, _checks.length)),
                      controllers: [
                        if (_kind == NoteKind.text)
                          _body
                        else
                          for (final check in _checks) check.controller,
                      ],
                    ),
                  ],
                ),
              ),
              if (_kind == NoteKind.text)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    gutter,
                    8,
                    gutter,
                    12 + math.max(keyboard, media.viewPadding.bottom),
                  ),
                  child: NoteFormatBar(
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
    final isText = _kind == NoteKind.text;
    final doneLast = ref.read(settingsProvider).checksDoneLast;
    final picked = await pickOption<Future<void> Function()>(
      context,
      title: l10n.commonMore,
      options: [
        PickOption(_showDetails, l10n.notesDetails, icon: VIcon.palette),
        PickOption(_addPhotos, l10n.notesPhotosAdd, icon: VIcon.photo),
        if (_id != null) ...[
          PickOption(
            _makeTasks,
            isText ? l10n.notesMakeTask : l10n.notesMakeTasks,
            icon: VIcon.tasks,
          ),
          PickOption(_duplicate, l10n.tasksDuplicate, icon: VIcon.copy),
        ],
        PickOption(
          () async => _switchKind(),
          isText ? l10n.notesToChecklist : l10n.notesToText,
          icon: isText ? VIcon.checkbox : VIcon.notes,
        ),
        if (!isText)
          PickOption(
            () => ref.read(updateSettingsProvider)(
              (s) => s.having(Setting.checksDoneLast, !doneLast),
            ),
            l10n.notesDoneLast,
            icon: VIcon.down,
            detail: doneLast ? l10n.commonOn : l10n.commonOff,
          ),
        PickOption(
          () => _toggleArchive(archived),
          archived ? l10n.notesUnarchive : l10n.notesArchive,
          icon: VIcon.archive,
        ),
        PickOption(_saveAsFile, l10n.notesSaveAs, icon: VIcon.upload),
        PickOption(_delete, l10n.commonDelete, icon: VIcon.trash, color: context.colors.danger),
      ],
    );
    if (mounted) await picked?.value?.call();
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
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'saving a note as a file');
      if (mounted) Toasts.show(context, l10n.dataErrorSave, icon: VIcon.alert);
    }
  }

  void _addCheck(int index) {
    final field = _newCheck('');
    _change(() => _checks.insert(index, field));
    WidgetsBinding.instance.addPostFrameCallback((_) => field.focus.requestFocus());
  }

  /// Several at once are easily missed, so they can be brought back.
  void _removeChecks(List<CheckField> checks) {
    final before = _written;
    _change(() => _checks.removeWhere(checks.contains));
    _letGo(checks);
    if (checks.length < 2) return;
    Toasts.show(
      context,
      context.l10n.notesDoneCleared(checks.length),
      icon: VIcon.check,
      actionLabel: context.l10n.commonUndo,
      onAction: () {
        if (mounted) _change(() => _showChecks(before));
      },
    );
  }
}
