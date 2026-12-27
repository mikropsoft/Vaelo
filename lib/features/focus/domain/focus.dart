import '../../../core/domain/day.dart';

enum FocusPhase { focus, shortBreak, longBreak }

/// A phase and the round it belongs to.
typedef FocusStep = ({FocusPhase phase, int round});

/// What the time is spent on: a task, a habit or nothing in particular.
typedef FocusAim = ({int? taskId, int? habitId});

const noFocusAim = (taskId: null, habitId: null);

class FocusSession {
  const FocusSession({
    required this.id,
    required this.taskId,
    required this.plannedSeconds,
    required this.elapsedSeconds,
    required this.startedAt,
    required this.endedAt,
    required this.day,
    required this.completed,
    this.habitId,
  });

  final int id;
  final int? taskId;
  final int plannedSeconds;
  final int elapsedSeconds;
  final DateTime startedAt;
  final DateTime endedAt;
  final Day day;

  /// False when the user ended the session early.
  final bool completed;

  /// The habit the time counted for.
  final int? habitId;

  FocusAim get aim => (taskId: taskId, habitId: habitId);
}

/// The running or paused timer. Only wall-clock moments are stored, so the
/// remaining time is right no matter how long the app was in the background.
class ActiveFocus {
  const ActiveFocus({
    required this.phase,
    required this.round,
    required this.plannedSeconds,
    required this.startedAt,
    required this.accumulatedMs,
    required this.resumedAt,
    required this.taskId,
    this.habitId,
  });

  final FocusPhase phase;

  /// 1-based focus round inside the current cycle.
  final int round;
  final int plannedSeconds;
  final DateTime startedAt;

  /// Time counted before the last resume.
  final int accumulatedMs;

  /// Null while paused.
  final DateTime? resumedAt;
  final int? taskId;
  final int? habitId;

  FocusAim get aim => (taskId: taskId, habitId: habitId);
  bool get isPaused => resumedAt == null;
  Duration get planned => Duration(seconds: plannedSeconds);

  Duration elapsed(DateTime now) {
    var ms = accumulatedMs;
    if (resumedAt != null) {
      final since = now.difference(resumedAt!).inMilliseconds;
      if (since > 0) ms += since;
    }
    final cap = planned.inMilliseconds;
    return Duration(milliseconds: ms > cap ? cap : ms);
  }

  Duration remaining(DateTime now) => planned - elapsed(now);
  bool isFinished(DateTime now) => remaining(now) <= Duration.zero;
  double progress(DateTime now) =>
      plannedSeconds == 0 ? 1 : elapsed(now).inMilliseconds / planned.inMilliseconds;

  /// The moment the phase ends if it keeps running, or null while paused.
  DateTime? get endsAt =>
      resumedAt?.add(Duration(milliseconds: planned.inMilliseconds - accumulatedMs));

  ActiveFocus paused(DateTime now) => ActiveFocus(
    phase: phase,
    round: round,
    plannedSeconds: plannedSeconds,
    startedAt: startedAt,
    accumulatedMs: elapsed(now).inMilliseconds,
    resumedAt: null,
    taskId: taskId,
    habitId: habitId,
  );

  ActiveFocus resumed(DateTime now) => ActiveFocus(
    phase: phase,
    round: round,
    plannedSeconds: plannedSeconds,
    startedAt: startedAt,
    accumulatedMs: accumulatedMs,
    resumedAt: now,
    taskId: taskId,
    habitId: habitId,
  );
}

class FocusPlan {
  const FocusPlan({
    this.focusMinutes = 25,
    this.shortBreakMinutes = 5,
    this.longBreakMinutes = 15,
    this.rounds = 4,
    this.dailyGoalMinutes = 100,
    this.autoStart = false,
    this.keepAwake = false,
  });

  final int focusMinutes;
  final int shortBreakMinutes;
  final int longBreakMinutes;

  /// Focus rounds before a long break.
  final int rounds;
  final int dailyGoalMinutes;

  /// Whether breaks and rounds follow each other without a tap.
  final bool autoStart;

  /// Whether the screen stays on while the timer is in front.
  final bool keepAwake;

  int minutesFor(FocusPhase phase) => switch (phase) {
    FocusPhase.focus => focusMinutes,
    FocusPhase.shortBreak => shortBreakMinutes,
    FocusPhase.longBreak => longBreakMinutes,
  };

  /// What follows a finished phase.
  FocusStep after(FocusPhase phase, int round) {
    if (phase == FocusPhase.focus) {
      return round >= rounds
          ? (phase: FocusPhase.longBreak, round: round)
          : (phase: FocusPhase.shortBreak, round: round);
    }
    return (phase: FocusPhase.focus, round: phase == FocusPhase.longBreak ? 1 : round + 1);
  }

  FocusPlan copyWith({
    int? focusMinutes,
    int? shortBreakMinutes,
    int? longBreakMinutes,
    int? rounds,
    int? dailyGoalMinutes,
    bool? autoStart,
    bool? keepAwake,
  }) => FocusPlan(
    focusMinutes: focusMinutes ?? this.focusMinutes,
    shortBreakMinutes: shortBreakMinutes ?? this.shortBreakMinutes,
    longBreakMinutes: longBreakMinutes ?? this.longBreakMinutes,
    rounds: rounds ?? this.rounds,
    dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
    autoStart: autoStart ?? this.autoStart,
    keepAwake: keepAwake ?? this.keepAwake,
  );
}

abstract interface class FocusRepository {
  /// Sessions shorter than this are discarded instead of recorded.
  static const minimumSeconds = 60;

  Stream<List<FocusSession>> watchSessions();
  Stream<ActiveFocus?> watchActive();
  Future<ActiveFocus?> loadActive();
  Future<void> saveActive(ActiveFocus? active);

  /// Stores a finished or ended focus phase and clears the active timer in one
  /// step, so reopening the app can never record it twice.
  Future<FocusSession?> finishActive(DateTime now);

  /// Moves the session and its XP to the trash and returns its place there.
  Future<int?> deleteSession(int id);
}
