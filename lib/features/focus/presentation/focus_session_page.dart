import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/system_bridge.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/aurora_background.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/progress.dart';
import '../../achievements/domain/experience.dart';
import '../domain/focus.dart';
import 'focus_aim.dart';
import 'focus_clock.dart';
import 'focus_controller.dart';

/// The quiet view: one ring, one time, nothing else. System bars step back
/// while it is open.
class FocusSessionPage extends ConsumerStatefulWidget {
  const FocusSessionPage({super.key});

  @override
  ConsumerState<FocusSessionPage> createState() => _FocusSessionPageState();
}

class _FocusSessionPageState extends ConsumerState<FocusSessionPage> {
  late final SystemBridge _system = ref.read(systemBridgeProvider);
  bool _awake = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    ref.listenManual(
      settingsProvider.select((s) => s.focusPlan.keepAwake),
      (_, _) => _keepAwake(),
    );
    ref.listenManual(activeFocusProvider, (before, now) {
      _keepAwake();
      if (before?.value != null && now.hasValue && now.value == null) _closeIfEmpty();
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    if (_awake) unawaited(_system.keepAwake(on: false));
    super.dispose();
  }

  void _keepAwake() {
    final active = ref.read(activeFocusProvider).value;
    final on =
        active != null && !active.isPaused && ref.read(settingsProvider).focusPlan.keepAwake;
    if (on == _awake) return;
    _awake = on;
    unawaited(_system.keepAwake(on: on));
  }

  /// A round that was ended from its notification after a few seconds leaves
  /// nothing to show.
  Future<void> _closeIfEmpty() async {
    await Future<void>.delayed(Motion.slow);
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    if (ref.read(activeFocusProvider).value != null) return;
    if (ref.read(finishedPhaseProvider) == null) await Navigator.of(context).maybePop();
  }

  Future<void> _finish(ActiveFocus active) async {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final controller = ref.read(focusControllerProvider);
    if (active.phase != FocusPhase.focus) return controller.finish();
    final seconds = active.elapsed(ref.read(clockProvider)()).inSeconds;
    final early = !active.isOpen || seconds < FocusRepository.minimumSeconds;
    final ok =
        !early ||
        await confirmAction(
          context,
          title: l10n.focusFinishTitle,
          message: seconds < FocusRepository.minimumSeconds
              ? l10n.focusFinishShortMessage
              : l10n.focusFinishMessage(fmt.duration(seconds ~/ 60)),
          confirmLabel: l10n.focusFinish,
          icon: VIcon.stop,
          destructive: false,
        );
    if (!ok) return;
    await controller.finish();
    if (mounted && ref.read(finishedPhaseProvider) == null) Navigator.of(context).pop();
  }

  void _leave() {
    ref.read(finishedPhaseProvider.notifier).set(null);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stored = ref.watch(activeFocusProvider);
    final active = stored.value;
    final finished = ref.watch(finishedPhaseProvider);
    final aim = active?.aim ?? finished?.aim ?? noFocusAim;

    return Stack(
      children: [
        const Positioned.fill(child: AuroraBackground(shift: 0.5)),
        SafeArea(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 28),
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: IconOrb(
                    icon: VIcon.down,
                    label: l10n.focusMinimize,
                    onTap: active == null ? _leave : () => Navigator.of(context).maybePop(),
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: Motion.slow,
                    child: active != null
                        ? _Running(
                            key: const ValueKey('running'),
                            active: active,
                            aim: ref.watch(focusAimNameProvider(aim)),
                            onFinish: () => _finish(active),
                          )
                        : finished != null
                        ? _Finished(
                            key: const ValueKey('finished'),
                            finished: finished,
                            onLeave: _leave,
                          )
                        : const SizedBox.shrink(),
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

/// Spreads its content over the free height, and lets it scroll where large
/// text or a short window leaves too little room.
class _Spread extends StatelessWidget {
  const _Spread({required this.builder});

  final List<Widget> Function(BuildContext context, Size room) builder;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: box.maxHeight),
        child: IntrinsicHeight(child: Column(children: builder(context, box.biggest))),
      ),
    ),
  );
}

class _Running extends ConsumerWidget {
  const _Running({super.key, required this.active, required this.aim, required this.onFinish});

  final ActiveFocus active;
  final String? aim;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final plan = ref.watch(settingsProvider.select((s) => s.focusPlan));
    final focusing = active.phase == FocusPhase.focus;
    final controller = ref.read(focusControllerProvider);
    final endsAt = active.endsAt;

    return _Spread(
      builder: (context, room) => [
        const Spacer(flex: 2),
        Text(
          phaseLabel(l10n, active.phase),
          textAlign: TextAlign.center,
          style: context.text.title,
        ),
        const SizedBox(height: 6),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Text(
            focusing ? aim ?? '' : '',
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySoft,
          ),
        ),
        const Spacer(),
        _Breathing(
          active: !active.isPaused,
          child: FocusClock(
            active: active,
            builder: (context, time, progress) {
              final size = [room.width - 24, room.height * 0.46, 310.0].reduce(math.min);
              return ProgressRing(
                value: active.isOpen ? progress : 1 - progress,
                size: math.max(size, 190),
                stroke: 14,
                colors: focusing ? null : (colors.success, colors.aura.end),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      fmt.countdown(time),
                      textScaler: TextScaler.noScaling,
                      style: context.text.hero.copyWith(
                        fontSize:
                            (time.inHours > 0 ? 54 : 68) *
                            (size < 280 ? math.max(size, 190) / 280 : 1),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const SizedBox(height: 2),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: math.max(size, 190) * 0.72),
                      child: FitText(
                        endsAt == null
                            ? l10n.focusPausedState
                            : active.isOpen
                            ? l10n.focusSince(fmt.timeOf(active.startedAt))
                            : l10n.focusEndsAt(fmt.timeOf(endsAt)),
                        style: context.text.caption,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const Spacer(),
        Semantics(
          label: l10n.focusRoundOf('${active.round}', '${plan.rounds}'),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= plan.rounds; i++)
                AnimatedContainer(
                  duration: Motion.base,
                  width: i == active.round && focusing ? 26 : 9,
                  height: 9,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: i < active.round || i == active.round
                        ? colors.accent
                        : colors.ink.withValues(alpha: 0.14),
                  ),
                ),
            ],
          ),
        ),
        const Spacer(flex: 2),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: VButton(
                label: focusing ? l10n.focusFinish : l10n.focusSkipBreak,
                icon: focusing ? VIcon.stop : VIcon.skip,
                kind: ButtonKind.glass,
                expand: true,
                onTap: onFinish,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: VButton(
                label: active.isPaused ? l10n.focusResume : l10n.focusPause,
                icon: active.isPaused ? VIcon.play : VIcon.pause,
                expand: true,
                onTap: active.isPaused ? controller.resume : controller.pause,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Swells and settles slowly, like calm breathing. It moves a few times per
/// second instead of with every frame: nobody can tell, and a session of hours
/// costs far less battery.
class _Breathing extends StatefulWidget {
  const _Breathing({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<_Breathing> createState() => _BreathingState();
}

class _BreathingState extends State<_Breathing> {
  static const _tick = Duration(milliseconds: 150);

  /// Ticks from one end of a breath to the other.
  static const _ticks = 32;

  final _step = ValueNotifier(0);
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _run();
  }

  @override
  void didUpdateWidget(_Breathing old) {
    super.didUpdateWidget(old);
    _run();
  }

  void _run() {
    final moving =
        widget.active && !context.stillMotion && TickerMode.valuesOf(context).enabled;
    if (moving == (_timer != null)) return;
    _timer?.cancel();
    _timer = moving ? Timer.periodic(_tick, (_) => _step.value++) : null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _step.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      Positioned.fill(
        child: RepaintBoundary(
          child: ValueListenableBuilder(
            valueListenable: _step,
            builder: (context, step, _) {
              final phase = step % (2 * _ticks);
              final t = Curves.easeInOut.transform(
                (phase <= _ticks ? phase : 2 * _ticks - phase) / _ticks,
              );
              return DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: context.colors.aura.start.withValues(alpha: 0.10 + 0.12 * t),
                      blurRadius: 60 + 40 * t,
                      spreadRadius: -18 + 14 * t,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
      RepaintBoundary(child: widget.child),
    ],
  );
}

class _Finished extends ConsumerWidget {
  const _Finished({super.key, required this.finished, required this.onLeave});

  final FinishedPhase finished;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final session = finished.session;
    final focused = finished.phase == FocusPhase.focus;
    final next = finished.next;
    final xp = (ref.watch(xpProvider).value ?? const <XpEvent>[])
        .where((e) => session != null && e.key == XpSource.focus.keyOf(session.id))
        .firstOrNull
        ?.amount;
    return _Spread(
      builder: (context, _) => [
        const Spacer(flex: 2),
        Entrance(
          child: IconBadge(
            icon: focused ? VIcon.check : VIcon.cup,
            color: focused ? colors.success : colors.aura.end,
            size: 104,
          ),
        ),
        const SizedBox(height: 28),
        Entrance(
          index: 2,
          child: Text(
            focused ? l10n.focusDoneTitle : l10n.focusBreakDoneTitle,
            textAlign: TextAlign.center,
            style: context.text.display,
          ),
        ),
        const SizedBox(height: 8),
        Entrance(
          index: 3,
          child: Text(
            session == null
                ? l10n.focusBreakDoneMessage
                : l10n.focusDoneMessage(context.fmt.duration(session.elapsedSeconds ~/ 60)),
            textAlign: TextAlign.center,
            style: context.text.bodySoft,
          ),
        ),
        if (xp != null) ...[
          const SizedBox(height: 18),
          Entrance(
            index: 4,
            child: Text(
              l10n.focusXp('$xp'),
              style: context.text.heading.copyWith(color: colors.accent),
            ),
          ),
        ],
        const Spacer(flex: 3),
        const SizedBox(height: 20),
        VButton(
          label: startLabel(l10n, next.phase),
          icon: next.phase == FocusPhase.focus ? VIcon.play : VIcon.cup,
          expand: true,
          onTap: () => ref
              .read(focusControllerProvider)
              .start(phase: next.phase, round: next.round, aim: finished.aim),
        ),
        const SizedBox(height: 10),
        VButton(label: l10n.focusLeave, kind: ButtonKind.quiet, expand: true, onTap: onLeave),
      ],
    );
  }
}
