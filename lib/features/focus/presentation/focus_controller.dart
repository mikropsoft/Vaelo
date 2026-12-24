import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/reminder_planner.dart';
import '../../../core/providers/providers.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/focus.dart';

/// A phase that has just ended, waiting for the user to choose what comes next.
class FinishedPhase {
  const FinishedPhase({
    required this.phase,
    required this.next,
    required this.taskId,
    required this.session,
  });

  final FocusPhase phase;
  final ({FocusPhase phase, int round}) next;
  final int? taskId;

  /// What was recorded, or null after breaks.
  final FocusSession? session;
}

class FinishedPhaseNotifier extends Notifier<FinishedPhase?> {
  @override
  FinishedPhase? build() => null;

  void set(FinishedPhase? value) => state = value;
}

final finishedPhaseProvider = NotifierProvider<FinishedPhaseNotifier, FinishedPhase?>(
  FinishedPhaseNotifier.new,
);

/// Starts, pauses and ends focus phases.
///
/// The database holds the running phase, so this class only reacts to it: it
/// wakes up at the end, and mirrors the timer into notifications that Android
/// delivers even if the app is gone.
class FocusController {
  FocusController(this._ref);

  final Ref _ref;
  Timer? _endTimer;
  bool _settling = false;
  bool _starting = false;

  static const endNoticeId = 900000001;
  static const liveNoticeId = 900000002;
  static const route = '/focus';

  FocusRepository get _repository => _ref.read(focusRepositoryProvider);
  DateTime get _now => _ref.read(clockProvider)();

  void dispose() => _endTimer?.cancel();

  /// Called for every change of the stored timer, including the first load.
  void follow(ActiveFocus? active) {
    _endTimer?.cancel();
    final endsAt = active?.endsAt;
    if (endsAt == null) return;
    final left = endsAt.difference(_now);
    _endTimer = Timer(left.isNegative ? Duration.zero : left, settle);
  }

  Future<void> start({FocusPhase phase = FocusPhase.focus, int round = 1, int? taskId}) async {
    // Two quick taps would replace the notification the first one is creating.
    if (_starting) return;
    _starting = true;
    try {
      await _start(phase, round, taskId);
    } finally {
      _starting = false;
    }
  }

  Future<void> _start(FocusPhase phase, int round, int? taskId) async {
    final minutes = _ref.read(settingsProvider).focusPlan.minutesFor(phase);
    final active = ActiveFocus(
      phase: phase,
      round: round,
      plannedSeconds: minutes * 60,
      startedAt: _now,
      accumulatedMs: 0,
      resumedAt: _now,
      taskId: taskId,
    );
    _ref.read(finishedPhaseProvider.notifier).set(null);
    await _repository.saveActive(active);
    await _announce(active);
  }

  Future<void> pause() async {
    final active = await _repository.loadActive();
    if (active == null || active.isPaused || active.isFinished(_now)) return;
    await _repository.saveActive(active.paused(_now));
    await _silence();
  }

  Future<void> resume() async {
    final active = await _repository.loadActive();
    if (active == null || !active.isPaused) return;
    final resumed = active.resumed(_now);
    await _repository.saveActive(resumed);
    await _announce(resumed);
  }

  /// Ends the phase now. Focused time is kept if it is long enough.
  Future<void> finish() async {
    final active = await _repository.loadActive();
    if (active == null) return;
    await _close(active);
    await _silence();
  }

  /// Records a phase whose time has run out, whether the app was open or not.
  Future<void> settle() async {
    if (_settling) return;
    _settling = true;
    try {
      final active = await _repository.loadActive();
      if (active == null || active.isPaused) return;
      if (!active.isFinished(_now)) {
        follow(active);
        return;
      }
      await _close(active);
      await _ref.read(notificationGatewayProvider).cancel(liveNoticeId);
    } finally {
      _settling = false;
    }
  }

  Future<void> _close(ActiveFocus active) async {
    final plan = _ref.read(settingsProvider).focusPlan;
    final session = await _repository.finishActive(_now);
    _ref
        .read(finishedPhaseProvider.notifier)
        .set(
          active.phase == FocusPhase.focus && session == null
              ? null
              : FinishedPhase(
                  phase: active.phase,
                  next: plan.after(active.phase, active.round),
                  taskId: active.taskId,
                  session: session,
                ),
        );
  }

  Future<void> _announce(ActiveFocus active) async {
    final gateway = _ref.read(notificationGatewayProvider);
    await _silence();
    final muted = _ref.read(settingsProvider).mutedTopics.contains(ReminderTopic.focus);
    final endsAt = active.endsAt;
    if (muted || endsAt == null || !await gateway.isAllowed()) return;
    final l10n = _ref.read(formatsProvider).l10n;
    final focusing = active.phase == FocusPhase.focus;
    await gateway.schedule(
      PlannedReminder(
        id: endNoticeId,
        topic: ReminderTopic.focus,
        when: endsAt.toLocal(),
        title: focusing ? l10n.notifyFocusDoneTitle : l10n.notifyBreakDoneTitle,
        body: focusing ? l10n.notifyFocusDoneBody : l10n.notifyBreakDoneBody,
        route: route,
      ),
      channelName: l10n.channelFocus,
    );
    await gateway.showCountdown(
      id: liveNoticeId,
      channelName: l10n.channelFocusLive,
      title: focusing ? l10n.notifyFocusRunning : l10n.notifyBreakRunning,
      body: l10n.notifyFocusLiveBody,
      endsAt: endsAt,
      route: route,
    );
  }

  Future<void> _silence() async {
    final gateway = _ref.read(notificationGatewayProvider);
    await gateway.cancel(endNoticeId);
    await gateway.cancel(liveNoticeId);
  }
}

final focusControllerProvider = Provider<FocusController>((ref) {
  final controller = FocusController(ref);
  ref.onDispose(controller.dispose);
  ref.listen(
    activeFocusProvider,
    (_, next) => controller.follow(next.value),
    fireImmediately: true,
  );
  return controller;
});
