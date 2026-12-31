import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/lost_text.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/utils/auto_save.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/text_field.dart';
import '../domain/weekly_review.dart';

/// The two written parts of a review, saved while typing.
class ReviewNotes extends ConsumerStatefulWidget {
  const ReviewNotes({super.key, required this.week});

  final Day week;

  @override
  ConsumerState<ReviewNotes> createState() => _ReviewNotesState();
}

class _ReviewNotesState extends ConsumerState<ReviewNotes> with WidgetsBindingObserver {
  late final ReviewRepository _repository;
  late final WeeklyReview? _initial = (ref.read(reviewsProvider).value ?? const [])
      .where((r) => r.weekStart == widget.week)
      .firstOrNull;
  late final _wins = TextEditingController(text: _initial?.wins ?? '');
  late final _lessons = TextEditingController(text: _initial?.lessons ?? '');
  late String _last;
  late final AutoSave _saver;
  late final String _name = ref.read(formatsProvider).date(widget.week);
  bool _toldFailure = false;

  String get _content => '${_wins.text}\u0000${_lessons.text}';

  @override
  void initState() {
    super.initState();
    _repository = ref.read(reviewRepositoryProvider);
    _name;
    _saver = AutoSave(
      capture: _capture,
      onChanged: _onSaveState,
      onLost: ref.read(unsavedTextsProvider).keep,
    );
    _last = _content;
    WidgetsBinding.instance.addObserver(this);
    _wins.addListener(_touch);
    _lessons.addListener(_touch);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) unawaited(_saver.flush());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_saver.close());
    _wins.dispose();
    _lessons.dispose();
    super.dispose();
  }

  void _touch() {
    if (_content == _last) return;
    _last = _content;
    _saver.touch();
  }

  Unsaved _capture() {
    final (wins, lessons) = (_wins.text, _lessons.text);
    return (
      write: () => _repository.saveReview(weekStart: widget.week, wins: wins, lessons: lessons),
      text: LostText(title: _name, text: '$wins\n$lessons'),
    );
  }

  void _onSaveState() {
    if (!mounted) return;
    if (_saver.failed && !_toldFailure) {
      Toasts.show(context, context.l10n.saveRetrying, icon: VIcon.alert);
    }
    _toldFailure = _saver.failed;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        VTextField(
          controller: _wins,
          label: l10n.reviewWins,
          hint: l10n.reviewWinsHint,
          minLines: 3,
          maxLines: 12,
          maxLength: 4000,
        ),
        const SizedBox(height: 16),
        VTextField(
          controller: _lessons,
          label: l10n.reviewLessons,
          hint: l10n.reviewLessonsHint,
          minLines: 3,
          maxLines: 12,
          maxLength: 4000,
        ),
      ],
    );
  }
}
