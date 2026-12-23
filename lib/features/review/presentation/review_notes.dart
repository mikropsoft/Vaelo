import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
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
  late String _saved;
  Timer? _debounce;

  String get _content => '${_wins.text}\u0000${_lessons.text}';

  @override
  void initState() {
    super.initState();
    _repository = ref.read(reviewRepositoryProvider);
    _saved = _content;
    WidgetsBinding.instance.addObserver(this);
    _wins.addListener(_touch);
    _lessons.addListener(_touch);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _flush();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _flush();
    _wins.dispose();
    _lessons.dispose();
    super.dispose();
  }

  void _touch() {
    if (_content == _saved) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), _flush);
  }

  void _flush() {
    _debounce?.cancel();
    if (_content == _saved) return;
    _saved = _content;
    unawaited(
      _repository.saveReview(weekStart: widget.week, wins: _wins.text, lessons: _lessons.text),
    );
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
