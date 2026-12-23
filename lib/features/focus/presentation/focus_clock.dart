import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../domain/focus.dart';

String phaseLabel(AppLocalizations l10n, FocusPhase phase) => switch (phase) {
  FocusPhase.focus => l10n.focusPhaseFocus,
  FocusPhase.shortBreak => l10n.focusPhaseShortBreak,
  FocusPhase.longBreak => l10n.focusPhaseLongBreak,
};

/// Rebuilds [builder] as the timer moves on. The time always comes from the
/// wall clock, never from counting ticks.
class FocusClock extends ConsumerStatefulWidget {
  const FocusClock({super.key, required this.active, required this.builder});

  final ActiveFocus active;
  final Widget Function(BuildContext context, Duration remaining, double progress) builder;

  @override
  ConsumerState<FocusClock> createState() => _FocusClockState();
}

class _FocusClockState extends ConsumerState<FocusClock> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _run();
  }

  @override
  void didUpdateWidget(FocusClock old) {
    super.didUpdateWidget(old);
    _run();
  }

  void _run() {
    _timer?.cancel();
    if (widget.active.isPaused) return;
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = ref.read(clockProvider)();
    return widget.builder(
      context,
      widget.active.remaining(now),
      widget.active.progress(now).clamp(0, 1),
    );
  }
}
