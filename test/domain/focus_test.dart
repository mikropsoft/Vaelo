import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/focus/domain/focus.dart';

void main() {
  final start = DateTime(2026, 3, 11, 10);
  ActiveFocus running() => ActiveFocus(
    phase: FocusPhase.focus,
    round: 1,
    plannedSeconds: 25 * 60,
    startedAt: start,
    accumulatedMs: 0,
    resumedAt: start,
    taskId: null,
  );

  test('the remaining time follows the clock, not a counter', () {
    final focus = running();
    expect(
      focus.remaining(start.add(const Duration(minutes: 10))),
      const Duration(minutes: 15),
    );
    expect(focus.isFinished(start.add(const Duration(minutes: 25))), isTrue);
    expect(focus.remaining(start.add(const Duration(hours: 9))), Duration.zero);
    expect(focus.endsAt, start.add(const Duration(minutes: 25)));
  });

  test('pauses do not count', () {
    final paused = running().paused(start.add(const Duration(minutes: 5)));
    expect(paused.endsAt, isNull);
    expect(paused.elapsed(start.add(const Duration(hours: 2))), const Duration(minutes: 5));
    final resumed = paused.resumed(start.add(const Duration(hours: 2)));
    expect(resumed.endsAt, start.add(const Duration(hours: 2, minutes: 20)));
  });

  test('a clock set backwards never adds time', () {
    expect(running().elapsed(start.subtract(const Duration(hours: 1))), Duration.zero);
  });

  test('a long break follows the last round and the cycle restarts', () {
    const plan = FocusPlan(rounds: 2);
    expect(plan.after(FocusPhase.focus, 1), (phase: FocusPhase.shortBreak, round: 1));
    expect(plan.after(FocusPhase.shortBreak, 1), (phase: FocusPhase.focus, round: 2));
    expect(plan.after(FocusPhase.focus, 2), (phase: FocusPhase.longBreak, round: 2));
    expect(plan.after(FocusPhase.longBreak, 2), (phase: FocusPhase.focus, round: 1));
  });

  test('with an open end the clock counts up, but not forever', () {
    final open = ActiveFocus(
      phase: FocusPhase.focus,
      round: 1,
      plannedSeconds: 0,
      startedAt: start,
      accumulatedMs: 0,
      resumedAt: start,
      taskId: null,
    );
    final later = start.add(const Duration(minutes: 75));
    expect(open.shown(later), const Duration(minutes: 75));
    expect((open.progress(later), open.isFinished(later)), (0.25, false));
    expect(open.isFinished(start.add(const Duration(hours: 13))), isTrue);
    expect(open.elapsed(start.add(const Duration(days: 3))), ActiveFocus.longest);
    final resumed = open.paused(later).resumed(later.add(const Duration(minutes: 30)));
    expect(resumed.since, start.add(const Duration(minutes: 30)));
  });

  test('a preset changes the rhythm and nothing else', () {
    const plan = FocusPlan(dailyGoalMinutes: 200, keepAwake: true);
    final next = FocusPreset.usual[1].over(plan);
    expect(
      (next.focusMinutes, next.rounds, next.dailyGoalMinutes, next.keepAwake),
      (50, 3, 200, true),
    );
    final own = FocusPreset.of(plan.copyWith(openEnded: true), name: 'Deep');
    final back = FocusPreset.decode(FocusPreset.encode([own])).single;
    expect((back.name, back.over(plan) == plan.copyWith(openEnded: true)), ('Deep', true));
  });
}
