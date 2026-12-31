import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/lost_text.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/auto_save.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/journal.dart';
import 'journal_labels.dart';
import 'journal_questions_sheet.dart';
import 'mood_face.dart';

class JournalEntryPage extends ConsumerWidget {
  const JournalEntryPage({super.key, required this.day});

  final Day day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final journal = ref.watch(journalProvider);
    final questions = ref.watch(journalQuestionsProvider);
    if (!journal.hasValue || !questions.hasValue) {
      return VPage(
        title: context.l10n.journalTitle,
        slivers: const [PageBox(child: LoadingState())],
      );
    }
    final item = journal.value!.where((j) => j.entry.day == day).firstOrNull;
    return _EntryForm(day: day, item: item);
  }
}

class _EntryForm extends ConsumerStatefulWidget {
  const _EntryForm({required this.day, required this.item});

  final Day day;
  final JournalItem? item;

  @override
  ConsumerState<_EntryForm> createState() => _EntryFormState();
}

class _EntryFormState extends ConsumerState<_EntryForm> with WidgetsBindingObserver {
  late final JournalRepository _repository;
  late final _initial = widget.item;
  late final _highlight = TextEditingController(text: _initial?.entry.highlight ?? '');
  late final _reflection = TextEditingController(text: _initial?.entry.reflection ?? '');

  /// Today's questions, plus any older ones that were answered.
  late final Map<JournalPrompt, TextEditingController> _answers = {
    for (final prompt in {
      if (ref.read(settingsProvider).journalPrompts) ...JournalPrompt.forDay(widget.day),
      for (final answer in _initial?.answers ?? const <JournalAnswer>[]) answer.prompt,
    })
      prompt: TextEditingController(
        text: _initial?.answers.where((a) => a.prompt == prompt).firstOrNull?.answer ?? '',
      ),
  };

  /// The answers to the user's own questions by the number of the question,
  /// also to those that are no longer asked.
  late final Map<int, TextEditingController> _own = {
    for (final (:question, :answer)
        in _initial?.own ?? const <({JournalQuestion question, String answer})>[])
      question.id: TextEditingController(text: answer),
  };
  late Mood? _mood = _initial?.entry.mood;
  late int? _rating = _initial?.entry.rating;

  late final AutoSave _saver;
  late final String _name = ref.read(formatsProvider).fullDate(widget.day);
  bool _toldFailure = false;

  Iterable<TextEditingController> get _controllers => [
    _highlight,
    _reflection,
    ..._answers.values,
    ..._own.values,
  ];

  @override
  void initState() {
    super.initState();
    _repository = ref.read(journalRepositoryProvider);
    _name;
    _saver = AutoSave(
      capture: _capture,
      onChanged: _onSaveState,
      onLost: ref.read(unsavedTextsProvider).keep,
    );
    WidgetsBinding.instance.addObserver(this);
    _controllers.forEach(_watch);
  }

  void _watch(TextEditingController controller) {
    var last = controller.text;
    controller.addListener(() {
      if (controller.text == last) return;
      last = controller.text;
      _saver.touch();
    });
  }

  TextEditingController _ownAnswer(JournalQuestion question) =>
      _own.putIfAbsent(question.id, () {
        final controller = TextEditingController();
        _watch(controller);
        return controller;
      });

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) unawaited(_saver.flush());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_saver.close());
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onSaveState() {
    if (!mounted) return;
    setState(() {});
    if (_saver.failed && !_toldFailure) {
      Toasts.show(context, context.l10n.saveRetrying, icon: VIcon.alert);
    }
    _toldFailure = _saver.failed;
  }

  Unsaved _capture() {
    final draft = JournalDraft(
      day: widget.day,
      mood: _mood,
      rating: _rating,
      highlight: _highlight.text,
      reflection: _reflection.text,
      answers: {for (final e in _answers.entries) e.key: e.value.text},
      own: {for (final e in _own.entries) e.key: e.value.text},
    );
    return (
      write: () => _repository.save(draft),
      text: LostText(
        title: _name,
        text: [
          for (final controller in _controllers)
            if (controller.text.trim().isNotEmpty) controller.text.trim(),
        ].join('\n\n'),
      ),
    );
  }

  Future<void> _delete(int id) async {
    final deleted = await deleteToTrash(
      context,
      ref,
      title: context.l10n.journalDeleteTitle,
      delete: () async {
        await _saver.flush();
        await _saver.stop();
        return _repository.delete(id);
      },
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final id = widget.item?.entry.id;
    final page = VPage(
      title: context.fmt.relative(widget.day, ref.watch(todayProvider)),
      actions: [
        if (id != null)
          IconOrb(icon: VIcon.trash, label: l10n.commonDelete, onTap: () => _delete(id)),
      ],
      slivers: [
        PageBox(child: Text(context.fmt.fullDate(widget.day), style: context.text.bodySoft)),
        PageBox(
          top: 16,
          child: GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.journalMoodQuestion, style: context.text.heading),
                const SizedBox(height: 16),
                MoodPicker(
                  value: _mood,
                  onChanged: (mood) => setState(() {
                    _mood = _mood == mood ? null : mood;
                    _saver.touch();
                  }),
                ),
              ],
            ),
          ),
        ),
        PageBox(
          top: 14,
          child: GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.journalRating, style: context.text.heading),
                const SizedBox(height: 14),
                _RatingScale(
                  value: _rating,
                  onChanged: (rating) => setState(() {
                    _rating = _rating == rating ? null : rating;
                    _saver.touch();
                  }),
                ),
              ],
            ),
          ),
        ),
        PageBox(
          top: 20,
          child: VTextField(
            controller: _highlight,
            label: l10n.journalHighlight,
            hint: l10n.journalHighlightHint,
            icon: VIcon.star,
            maxLines: 3,
            maxLength: 300,
          ),
        ),
        PageBox(
          child: SectionHeader(
            title: l10n.journalQuestions,
            trailing: IconOrb(
              icon: VIcon.pen,
              label: l10n.journalOwnQuestions,
              size: 40,
              quiet: true,
              onTap: () =>
                  showVSheet<void>(context, builder: (_) => const JournalQuestionsSheet()),
            ),
          ),
        ),
        for (final (label, controller) in [
          for (final question
              in ref.watch(journalQuestionsProvider).value ?? const <JournalQuestion>[])
            if (!question.isArchived || _own.containsKey(question.id))
              (question.question, _ownAnswer(question)),
          for (final MapEntry(key: prompt, value: controller) in _answers.entries)
            (promptLabel(l10n, prompt), controller),
        ])
          PageBox(
            key: ObjectKey(controller),
            bottom: 16,
            child: FormBlock(
              label: label,
              child: VTextField(
                controller: controller,
                hint: l10n.journalAnswerHint,
                minLines: 2,
                maxLines: 10,
                maxLength: 4000,
              ),
            ),
          ),
        PageBox(
          top: 4,
          child: VTextField(
            controller: _reflection,
            label: l10n.journalReflection,
            hint: l10n.journalReflectionHint,
            minLines: 5,
            maxLines: null,
            maxLength: 20000,
          ),
        ),
        PageBox(
          top: 16,
          child: Row(
            children: [
              VIconView(VIcon.lock, size: 14, color: context.colors.inkFaint),
              const SizedBox(width: 7),
              Expanded(child: Text(l10n.journalPrivate, style: context.text.captionFaint)),
            ],
          ),
        ),
      ],
    );
    return UnsavedGuard(canLeave: !_saver.failed, dirty: () => _saver.failed, child: page);
  }
}

/// Ten rising bars; tap one to rate the day.
class _RatingScale extends StatelessWidget {
  const _RatingScale({required this.value, required this.onChanged});

  final int? value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      height: 74,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 1; i <= 10; i++)
            Expanded(
              child: Pressable(
                onTap: () => onChanged(i),
                selected: value == i,
                excludeChildSemantics: true,
                semanticLabel: context.l10n.journalRatingValue('$i'),
                scale: 0.92,
                child: Container(
                  color: const Color(0x00000000),
                  alignment: Alignment.bottomCenter,
                  padding: const EdgeInsets.symmetric(horizontal: 2.5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      AnimatedContainer(
                        duration: Motion.base,
                        curve: Motion.ease,
                        height: 14 + i * 3.4,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                          color: i <= (value ?? 0)
                              ? Color.lerp(colors.aura.start, colors.aura.end, i / 10)
                              : colors.ink.withValues(alpha: 0.09),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '$i',
                        textScaler: TextScaler.noScaling,
                        style: context.text.micro.copyWith(
                          color: value == i ? colors.ink : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
