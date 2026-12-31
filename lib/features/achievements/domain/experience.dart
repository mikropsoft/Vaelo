import 'dart:math' as math;

import '../../../core/domain/day.dart';

enum XpSource {
  task,
  habit,
  focus,
  goal,
  milestone,
  journal,
  review,
  achievement;

  /// The name of the award for [id] in the history. Every part of the app gets
  /// it from here, as an award that is called differently would be paid twice.
  String keyOf(Object id) => '$name:$id';
}

/// One award. [key] names the activity that earned it and is unique, so the
/// same activity can never pay out twice.
class XpEvent {
  const XpEvent({
    required this.id,
    required this.key,
    required this.source,
    required this.amount,
    required this.day,
    required this.createdAt,
  });

  final int id;
  final String key;
  final XpSource source;
  final int amount;
  final Day day;
  final DateTime createdAt;
}

abstract final class XpRules {
  static const subtaskBonus = 2;
  static const habit = 8;
  static const milestone = 40;
  static const goal = 150;
  static const journal = 15;
  static const review = 50;

  /// Most XP a source can pay per day. Real days stay below it; it only stops
  /// adding and ticking off throwaway items.
  static const dailyCap = {
    XpSource.task: 200,
    XpSource.habit: 160,
    XpSource.focus: 240,
    XpSource.goal: 450,
    XpSource.milestone: 240,
  };

  static int task({required int priority, required int subtasks}) =>
      10 + priority * 5 + math.min(subtasks, 5) * subtaskBonus;

  /// One XP per focused minute.
  static int focus(int seconds) => seconds ~/ 60;
}

/// Total XP mapped to a level. Level n needs 100 + 50 * (n - 1) XP to clear.
class LevelProgress {
  factory LevelProgress(int totalXp) {
    var level = 1;
    var rest = totalXp;
    while (rest >= costOf(level)) {
      rest -= costOf(level);
      level++;
    }
    return LevelProgress._(totalXp, level, rest);
  }

  const LevelProgress._(this.totalXp, this.level, this.intoLevel);

  final int totalXp;
  final int level;
  final int intoLevel;

  static int costOf(int level) => 100 + 50 * (level - 1);

  int get levelCost => costOf(level);
  int get toNext => levelCost - intoLevel;
  double get progress => intoLevel / levelCost;
}

class AchievementUnlock {
  const AchievementUnlock({required this.key, required this.day, required this.unlockedAt});

  final String key;
  final Day day;
  final DateTime unlockedAt;
}

abstract interface class ExperienceRepository {
  Stream<List<XpEvent>> watchEvents();
  Stream<List<AchievementUnlock>> watchUnlocks();

  /// Records the unlock and its XP once. Returns false if it already existed.
  Future<bool> unlock(String key, {required int xp});
}
