import 'dart:convert';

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

  /// Nobody works for longer in one go. A timer that was forgotten ends here.
  static const longest = Duration(hours: 12);

  final FocusPhase phase;

  /// 1-based focus round inside the current cycle.
  final int round;

  /// Zero for a phase that counts up until the user ends it.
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
  bool get isOpen => plannedSeconds == 0;
  Duration get _limit => isOpen ? longest : Duration(seconds: plannedSeconds);

  Duration elapsed(DateTime now) {
    var ms = accumulatedMs;
    if (resumedAt != null) {
      final since = now.difference(resumedAt!).inMilliseconds;
      if (since > 0) ms += since;
    }
    final cap = _limit.inMilliseconds;
    return Duration(milliseconds: ms > cap ? cap : ms);
  }

  Duration remaining(DateTime now) => _limit - elapsed(now);
  bool isFinished(DateTime now) => remaining(now) <= Duration.zero;

  /// What a clock shows: the time that is left, or with an open end the time
  /// that has passed.
  Duration shown(DateTime now) => isOpen ? elapsed(now) : remaining(now);

  /// How much of the phase is over. With an open end it goes round every hour.
  double progress(DateTime now) => isOpen
      ? elapsed(now).inMilliseconds / Duration.millisecondsPerHour % 1
      : elapsed(now).inMilliseconds / _limit.inMilliseconds;

  /// The moment the phase ends if it keeps running, or null while paused.
  DateTime? get endsAt =>
      resumedAt?.add(Duration(milliseconds: _limit.inMilliseconds - accumulatedMs));

  /// The moment it would have begun without pauses, or null while paused.
  DateTime? get since => resumedAt?.subtract(Duration(milliseconds: accumulatedMs));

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
    this.openEnded = false,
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

  /// Whether focusing counts up until the user ends it.
  final bool openEnded;

  /// Zero for no end.
  int minutesFor(FocusPhase phase) => switch (phase) {
    FocusPhase.focus => openEnded ? 0 : focusMinutes,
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
    bool? openEnded,
  }) => FocusPlan(
    focusMinutes: focusMinutes ?? this.focusMinutes,
    shortBreakMinutes: shortBreakMinutes ?? this.shortBreakMinutes,
    longBreakMinutes: longBreakMinutes ?? this.longBreakMinutes,
    rounds: rounds ?? this.rounds,
    dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
    autoStart: autoStart ?? this.autoStart,
    keepAwake: keepAwake ?? this.keepAwake,
    openEnded: openEnded ?? this.openEnded,
  );

  Object get _all => (
    focusMinutes,
    shortBreakMinutes,
    longBreakMinutes,
    rounds,
    dailyGoalMinutes,
    autoStart,
    keepAwake,
    openEnded,
  );

  @override
  bool operator ==(Object other) => other is FocusPlan && other._all == _all;

  @override
  int get hashCode => _all.hashCode;
}

/// A rhythm to choose with one tap. The usual ones have no name.
class FocusPreset {
  const FocusPreset({
    this.name = '',
    required this.focusMinutes,
    required this.shortBreakMinutes,
    required this.longBreakMinutes,
    required this.rounds,
    this.openEnded = false,
  });

  FocusPreset.of(FocusPlan plan, {this.name = ''})
    : focusMinutes = plan.focusMinutes,
      shortBreakMinutes = plan.shortBreakMinutes,
      longBreakMinutes = plan.longBreakMinutes,
      rounds = plan.rounds,
      openEnded = plan.openEnded;

  FocusPreset._fromJson(Map<String, dynamic> json)
    : name = json['name'] as String,
      focusMinutes = json['focus'] as int,
      shortBreakMinutes = json['short'] as int,
      longBreakMinutes = json['long'] as int,
      rounds = json['rounds'] as int,
      openEnded = json['open'] as bool;

  static const usual = [
    FocusPreset(focusMinutes: 25, shortBreakMinutes: 5, longBreakMinutes: 15, rounds: 4),
    FocusPreset(focusMinutes: 50, shortBreakMinutes: 10, longBreakMinutes: 20, rounds: 3),
    FocusPreset(focusMinutes: 90, shortBreakMinutes: 20, longBreakMinutes: 30, rounds: 2),
  ];

  final String name;
  final int focusMinutes;
  final int shortBreakMinutes;
  final int longBreakMinutes;
  final int rounds;
  final bool openEnded;

  /// [plan] with this rhythm. What has nothing to do with it stays.
  FocusPlan over(FocusPlan plan) => plan.copyWith(
    focusMinutes: focusMinutes,
    shortBreakMinutes: shortBreakMinutes,
    longBreakMinutes: longBreakMinutes,
    rounds: rounds,
    openEnded: openEnded,
  );

  static List<FocusPreset> decode(String raw) => [
    for (final json in jsonDecode(raw) as List<dynamic>)
      FocusPreset._fromJson(json as Map<String, dynamic>),
  ];

  static String encode(List<FocusPreset> presets) => jsonEncode([
    for (final preset in presets)
      {
        'name': preset.name,
        'focus': preset.focusMinutes,
        'short': preset.shortBreakMinutes,
        'long': preset.longBreakMinutes,
        'rounds': preset.rounds,
        'open': preset.openEnded,
      },
  ]);
}

/// A focus session as the user writes it down.
class FocusSessionDraft {
  const FocusSessionDraft({
    this.id,
    required this.startedAt,
    required this.minutes,
    this.aim = noFocusAim,
  });

  final int? id;
  final DateTime startedAt;
  final int minutes;
  final FocusAim aim;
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

  /// Adds a session that was not timed, or corrects one that was.
  Future<int> saveSession(FocusSessionDraft draft);

  /// Moves the session and its XP to the trash and returns its place there.
  Future<int?> deleteSession(int id);
}
