import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/notification_id.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/focus_alarm.dart';
import '../../../core/utils/trouble.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/focus.dart';

/// A phase that has just ended, waiting for the user to choose what comes next.
class FinishedPhase {
  const FinishedPhase({
    required this.phase,
    required this.next,
    required this.aim,
    required this.session,
  });

  final FocusPhase phase;
  final FocusStep next;
  final FocusAim aim;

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
  Future<void>? _settling;
  bool _starting = false;

  /// A phase that follows by itself begins only this shortly after the last
  /// one. Whoever comes back later decides on their own.
  static const _handover = Duration(minutes: 1);

  static int endNoticeId(FocusPhase phase) =>
      phase == FocusPhase.focus ? NotificationId.focusEnd : NotificationId.breakEnd;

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
    _endTimer = Timer(
      left.isNegative ? Duration.zero : left,
      () => settle().unattended('focus'),
    );
  }

  Future<void> start({
    FocusPhase phase = FocusPhase.focus,
    int round = 1,
    FocusAim aim = noFocusAim,
  }) async {
    // Two quick taps would replace the notification the first one is creating.
    if (_starting) return;
    _starting = true;
    try {
      await _start(phase, round, aim);
    } finally {
      _starting = false;
    }
  }

  Future<void> _start(
    FocusPhase phase,
    int round,
    FocusAim aim, {
    bool keepNotices = false,
  }) async {
    final minutes = _ref.read(settingsProvider).focusPlan.minutesFor(phase);
    final active = ActiveFocus(
      phase: phase,
      round: round,
      plannedSeconds: minutes * 60,
      startedAt: _now,
      accumulatedMs: 0,
      resumedAt: _now,
      taskId: aim.taskId,
      habitId: aim.habitId,
    );
    _ref.read(finishedPhaseProvider.notifier).set(null);
    await _repository.saveActive(active);
    await _wakeFor(active);
    await _announce(active, keepNotices: keepNotices);
  }

  /// Begins what follows the phase that has just ended. After a restart only
  /// the notice still knows what that was.
  Future<void> goOn({FocusStep? promised, FocusAim aim = noFocusAim}) async {
    await settle();
    if (await _repository.loadActive() != null) return;
    final finished = _ref.read(finishedPhaseProvider);
    final next = finished?.next ?? promised;
    await start(
      phase: next?.phase ?? FocusPhase.focus,
      round: next?.round ?? 1,
      aim: finished?.aim ?? aim,
    );
  }

  /// Only a phase that is followed by another one on its own needs the app at
  /// its end. Everything else is told by the notice.
  Future<void> _wakeFor(ActiveFocus? active) async {
    final follows = _ref.read(settingsProvider).focusPlan.autoStart;
    try {
      final open = active?.isOpen ?? true;
      await _ref.read(focusAlarmProvider).set(follows && !open ? active?.endsAt : null);
    } on Object catch (error, stack) {
      // The timer itself does not depend on it.
      reportTrouble(error, stack, 'focus');
    }
  }

  /// The choice whether phases follow each other has changed.
  Future<void> renewAlarm() async => _wakeFor(await _repository.loadActive());

  Future<void> pause() async {
    final active = await _repository.loadActive();
    if (active == null || active.isPaused || active.isFinished(_now)) return;
    final paused = active.paused(_now);
    await _repository.saveActive(paused);
    await _wakeFor(paused);
    await _announce(paused);
  }

  Future<void> resume() async {
    final active = await _repository.loadActive();
    if (active == null || !active.isPaused) return;
    final resumed = active.resumed(_now);
    await _repository.saveActive(resumed);
    await _wakeFor(resumed);
    await _announce(resumed);
  }

  /// Ends the phase now. Focused time is kept if it is long enough.
  Future<void> finish() async {
    final active = await _repository.loadActive();
    if (active == null) return;
    await _close(active);
    await _wakeFor(null);
    await _silence();
  }

  /// Records a phase whose time has run out, whether the app was open or not.
  Future<void> settle() => _settling ??= _settle().whenComplete(() => _settling = null);

  Future<void> _settle() async {
    final active = await _repository.loadActive();
    if (active == null || active.isPaused) return;
    if (!active.isFinished(_now)) {
      follow(active);
      return;
    }
    await _close(active);
    await _ref.read(notificationGatewayProvider).cancel(NotificationId.focusLive);
    final late = _now.difference(active.endsAt!);
    final finished = _ref.read(finishedPhaseProvider);
    if (finished != null &&
        late < _handover &&
        _ref.read(settingsProvider).focusPlan.autoStart) {
      final (:phase, :round) = finished.next;
      await _start(phase, round, finished.aim, keepNotices: true);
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
                  aim: active.aim,
                  session: session,
                ),
        );
  }

  Future<void> _announce(ActiveFocus active, {bool keepNotices = false}) async {
    final gateway = _ref.read(notificationGatewayProvider);
    if (!keepNotices) await _silence();
    final muted = _ref.read(settingsProvider).mutedTopics.contains(ReminderTopic.focus);
    if (muted || !await gateway.isAllowed()) return;
    final formats = _ref.read(formatsProvider);
    final l10n = formats.l10n;
    final focusing = active.phase == FocusPhase.focus;
    final endsAt = active.endsAt;
    final finishLabel = focusing ? l10n.focusFinish : l10n.focusSkipBreak;
    if (endsAt == null) {
      return gateway.showCountdown(
        id: NotificationId.focusLive,
        channelName: l10n.channelFocusLive,
        title: l10n.focusPausedState,
        body: formats.countdown(active.shown(_now)),
        route: route,
        buttons: {
          ReminderAction.focusResume: l10n.focusResume,
          ReminderAction.focusFinish: finishLabel,
        },
      );
    }
    if (!active.isOpen) {
      final next = _ref.read(settingsProvider).focusPlan.after(active.phase, active.round);
      await gateway.schedule(
        PlannedReminder(
          id: endNoticeId(active.phase),
          topic: ReminderTopic.focus,
          when: endsAt.toLocal(),
          title: focusing ? l10n.notifyFocusDoneTitle : l10n.notifyBreakDoneTitle,
          body: focusing ? l10n.notifyFocusDoneBody : l10n.notifyBreakDoneBody,
          route: route,
          sourceId: active.taskId,
          habitId: active.habitId,
          nextLabel: startLabel(l10n, next.phase),
          nextStep: next,
        ),
        channelName: l10n.channelFocus,
      );
    }
    await gateway.showCountdown(
      id: NotificationId.focusLive,
      channelName: l10n.channelFocusLive,
      title: focusing ? l10n.notifyFocusRunning : l10n.notifyBreakRunning,
      body: l10n.notifyFocusLiveBody,
      endsAt: active.isOpen ? null : endsAt,
      since: active.isOpen ? active.since : null,
      route: route,
      buttons: {
        ReminderAction.focusPause: l10n.focusPause,
        ReminderAction.focusFinish: finishLabel,
      },
    );
  }

  Future<void> _silence() async {
    final gateway = _ref.read(notificationGatewayProvider);
    await gateway.cancel(NotificationId.focusEnd);
    await gateway.cancel(NotificationId.breakEnd);
    await gateway.cancel(NotificationId.focusLive);
  }
}

/// The button that begins [phase].
String startLabel(AppLocalizations l10n, FocusPhase phase) => switch (phase) {
  FocusPhase.focus => l10n.focusStartNext,
  FocusPhase.shortBreak => l10n.focusStartShortBreak,
  FocusPhase.longBreak => l10n.focusStartLongBreak,
};

final focusControllerProvider = Provider<FocusController>((ref) {
  final controller = FocusController(ref);
  ref.onDispose(controller.dispose);
  ref.listen(
    activeFocusProvider,
    (_, next) => controller.follow(next.value),
    fireImmediately: true,
  );
  ref.listen(
    settingsProvider.select((s) => s.focusPlan.autoStart),
    (_, _) => controller.renewAlarm(),
  );
  return controller;
});
