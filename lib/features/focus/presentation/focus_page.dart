import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/states.dart';
import '../../habits/domain/habit.dart';
import '../../settings/domain/app_settings.dart';
import '../../tasks/domain/task.dart';
import '../domain/focus.dart';
import 'focus_aim.dart';
import 'focus_clock.dart';
import 'focus_controller.dart';
import 'focus_plan_sheet.dart';
import 'session_tile.dart';

class FocusPage extends ConsumerStatefulWidget {
  const FocusPage({super.key, this.aim = noFocusAim});

  final FocusAim aim;

  @override
  ConsumerState<FocusPage> createState() => _FocusPageState();
}

class _FocusPageState extends ConsumerState<FocusPage> {
  late FocusAim _aim = widget.aim;

  Future<void> _start() async {
    if (!ref.read(settingsProvider).mutedTopics.contains(ReminderTopic.focus)) {
      await ref.read(notificationGatewayProvider).requestPermission();
    }
    await ref.read(focusControllerProvider).start(aim: _aim);
    if (mounted) await context.push('/focus/session');
  }

  Future<void> _pickAim() async {
    final l10n = context.l10n;
    final tasks = ref.read(tasksProvider).value ?? const <TaskItem>[];
    final habits = ref.read(habitsProvider).value ?? const <Habit>[];
    final picked = await pickOption<FocusAim>(
      context,
      title: l10n.focusTaskPick,
      selected: _aim,
      options: [
        PickOption(noFocusAim, l10n.focusTaskNone, icon: VIcon.focus),
        for (final habit in habits)
          if (!habit.isArchived)
            PickOption((taskId: null, habitId: habit.id), habit.name, icon: VIcon.habits),
        for (final item in tasks)
          if (!item.task.isDone)
            PickOption((taskId: item.id, habitId: null), item.task.title, icon: VIcon.tasks),
      ],
    );
    if (picked?.value case final aim? when mounted) setState(() => _aim = aim);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final plan = ref.watch(settingsProvider.select((s) => s.focusPlan));
    final active = ref.watch(activeFocusProvider).value;
    final finished = ref.watch(finishedPhaseProvider);
    final sessions = ref.watch(sessionsProvider);
    final all = sessions.value ?? const <FocusSession>[];
    final minutesToday = focusMinutesOn(all, today);

    return VPage(
      title: l10n.focusTitle,
      actions: [
        IconOrb(
          icon: VIcon.clock,
          label: l10n.focusHistory,
          onTap: () => context.push('/focus/history'),
        ),
      ],
      footer: active == null && finished == null
          ? VButton(label: l10n.focusStart, icon: VIcon.play, expand: true, onTap: _start)
          : VButton(
              label: l10n.focusReturn,
              icon: VIcon.focus,
              expand: true,
              onTap: () => context.push('/focus/session'),
            ),
      slivers: [
        if (active != null)
          PageBox(top: 4, child: _RunningCard(active: active))
        else if (finished != null)
          PageBox(top: 4, child: _FinishedCard(finished: finished))
        else
          PageBox(
            top: 6,
            child: Entrance(
              child: Center(
                child: ProgressRing(
                  value: minutesToday / plan.dailyGoalMinutes,
                  size: 224,
                  stroke: 15,
                  semanticLabel: l10n.focusToday,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FitText(
                          l10n.focusToday,
                          maxLines: null,
                          textAlign: TextAlign.center,
                          style: context.text.caption,
                        ),
                        const SizedBox(height: 3),
                        FitText(
                          fmt.duration(minutesToday),
                          style: context.text.display.copyWith(fontSize: 34),
                        ),
                        const SizedBox(height: 3),
                        FitText(
                          l10n.focusGoalOf(fmt.duration(plan.dailyGoalMinutes)),
                          maxLines: null,
                          textAlign: TextAlign.center,
                          style: context.text.caption,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        const PageBox(child: _ExactAlarmHint()),
        if (active == null && finished == null)
          PageBox(
            top: 22,
            child: Entrance(
              index: 1,
              child: FormGroup(
                children: [
                  FormRow(
                    icon: _aim.habitId == null ? VIcon.tasks : VIcon.habits,
                    label: l10n.focusTask,
                    value: ref.watch(focusAimNameProvider(_aim)) ?? l10n.focusTaskNone,
                    onTap: _pickAim,
                  ),
                  FormRow(
                    icon: VIcon.clock,
                    label: l10n.focusPlanTitle,
                    value: [
                      fmt.duration(plan.focusMinutes),
                      fmt.duration(plan.shortBreakMinutes),
                      '×${plan.rounds}',
                    ].join(' · '),
                    onTap: () => showFocusPlan(context),
                  ),
                ],
              ),
            ),
          ),
        PageBox(
          top: 14,
          child: Entrance(
            index: 2,
            child: FocusWeekChart(sessions: all, day: today, goal: plan.dailyGoalMinutes),
          ),
        ),
        if (all.isNotEmpty) ...[
          PageBox(
            child: SectionHeader(
              title: l10n.focusHistory,
              trailing: LinkAction(
                label: l10n.commonSeeAll,
                onTap: () => context.push('/focus/history'),
              ),
            ),
          ),
          PageBox(
            child: Column(
              children: [
                for (final session in all.take(3))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SessionTile(session: session, showDay: true),
                  ),
              ],
            ),
          ),
        ] else if (sessions.hasValue)
          PageBox(
            top: 14,
            child: EmptyState(
              compact: true,
              icon: VIcon.focus,
              title: l10n.focusEmptyTitle,
              message: l10n.focusEmptyMessage,
            ),
          ),
      ],
    );
  }
}

int focusMinutesOn(Iterable<FocusSession> sessions, Day day) =>
    sessions.where((s) => s.day == day).fold(0, (sum, s) => sum + s.elapsedSeconds) ~/ 60;

class _RunningCard extends ConsumerWidget {
  const _RunningCard({required this.active});

  final ActiveFocus active;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return GlassPanel(
      strong: true,
      padding: const EdgeInsets.all(22),
      onTap: () => context.push('/focus/session'),
      child: FocusClock(
        active: active,
        builder: (context, remaining, progress) => Row(
          children: [
            ProgressRing(value: progress, size: 76, stroke: 7),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    active.isPaused ? l10n.focusPausedState : phaseLabel(l10n, active.phase),
                    style: context.text.labelSoft,
                  ),
                  Text(
                    context.fmt.countdown(remaining),
                    style: context.text.display.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shown when a phase ended while the app was closed or elsewhere.
class _FinishedCard extends StatelessWidget {
  const _FinishedCard({required this.finished});

  final FinishedPhase finished;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = finished.session;
    return GlassPanel(
      strong: true,
      padding: const EdgeInsets.all(22),
      onTap: () => context.push('/focus/session'),
      child: Row(
        children: [
          IconBadge(
            icon: session == null ? VIcon.cup : VIcon.check,
            color: context.colors.success,
            size: 60,
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session == null ? l10n.focusBreakDoneTitle : l10n.focusDoneTitle,
                  style: context.text.title.copyWith(fontSize: 22),
                ),
                Text(
                  session == null
                      ? l10n.focusBreakDoneMessage
                      : l10n.focusDoneMessage(
                          context.fmt.duration(session.elapsedSeconds ~/ 60),
                        ),
                  style: context.text.bodySoft,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Offers the exact-alarm permission while Android withholds it.
class _ExactAlarmHint extends ConsumerStatefulWidget {
  const _ExactAlarmHint();

  @override
  ConsumerState<_ExactAlarmHint> createState() => _ExactAlarmHintState();
}

class _ExactAlarmHintState extends ConsumerState<_ExactAlarmHint> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(onResume: _check);
  bool _missing = false;

  @override
  void initState() {
    super.initState();
    _lifecycle;
    _check();
  }

  Future<void> _check() async {
    final gateway = ref.read(notificationGatewayProvider);
    final missing = await gateway.isAllowed() && !await gateway.canScheduleExact();
    if (mounted && missing != _missing) setState(() => _missing = missing);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_missing) return const SizedBox.shrink();
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: GlassPanel(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 12, 14),
        child: Row(
          children: [
            IconBadge(icon: VIcon.bell, color: context.colors.warning, size: 40),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.focusExactTitle, style: context.text.label),
                  Text(l10n.focusExactMessage, style: context.text.caption),
                ],
              ),
            ),
            const SizedBox(width: 10),
            VButton(
              label: l10n.focusExactAllow,
              kind: ButtonKind.glass,
              compact: true,
              onTap: () => ref.read(notificationGatewayProvider).requestExact(),
            ),
          ],
        ),
      ),
    );
  }
}

class FocusWeekChart extends StatelessWidget {
  const FocusWeekChart({
    super.key,
    required this.sessions,
    required this.day,
    required this.goal,
  });

  final List<FocusSession> sessions;
  final Day day;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final week = fmt.week(day);
    final minutes = {for (final d in week.days) d: focusMinutesOn(sessions, d)};
    final total = minutes.values.fold(0, (a, b) => a + b);
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SplitRow(
            start: FitText(l10n.focusWeek, maxLines: null, style: context.text.heading),
            end: Text(fmt.duration(total), style: context.text.labelSoft),
          ),
          const SizedBox(height: 20),
          BarChart(
            points: [
              for (final MapEntry(key: d, value: m) in minutes.entries)
                ChartPoint(fmt.shortWeekday(d), m.toDouble(), detail: fmt.weekdayDate(d)),
            ],
            goal: ChartGoal(goal.toDouble(), l10n.focusGoalLine),
            format: (v) => fmt.duration(v.round()),
            axisFormat: (v) => fmt.number(v.round()),
            semanticLabel: l10n.focusWeek,
          ),
        ],
      ),
    );
  }
}
