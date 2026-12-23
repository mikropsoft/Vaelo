import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../tasks/domain/task.dart';

enum GoalHorizon { short, long }

enum GoalTracking { milestones, tasks, value }

class Goal {
  const Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.horizon,
    required this.tracking,
    required this.categoryId,
    required this.hue,
    required this.startDay,
    required this.endDay,
    required this.targetValue,
    required this.unit,
    required this.completedAt,
    required this.completedDay,
    required this.createdAt,
  });

  final int id;
  final String title;
  final String description;
  final GoalHorizon horizon;
  final GoalTracking tracking;
  final int? categoryId;
  final Hue hue;
  final Day startDay;
  final Day? endDay;
  final double? targetValue;
  final String unit;
  final DateTime? completedAt;
  final Day? completedDay;
  final DateTime createdAt;

  bool get isCompleted => completedAt != null;
}

class Milestone {
  const Milestone({
    required this.id,
    required this.goalId,
    required this.title,
    required this.dueDay,
    required this.completedAt,
    required this.completedDay,
    required this.sortOrder,
  });

  final int id;
  final int goalId;
  final String title;
  final Day? dueDay;
  final DateTime? completedAt;
  final Day? completedDay;
  final int sortOrder;

  bool get isDone => completedAt != null;
}

/// The value of a number-tracked goal at the end of [day].
class GoalValue {
  const GoalValue({
    required this.id,
    required this.goalId,
    required this.day,
    required this.value,
  });

  final int id;
  final int goalId;
  final Day day;
  final double value;
}

class GoalItem {
  const GoalItem({
    required this.goal,
    this.milestones = const [],
    this.values = const [],
    this.tasks = const [],
  });

  final Goal goal;
  final List<Milestone> milestones;

  /// Ordered by day.
  final List<GoalValue> values;
  final List<Task> tasks;

  int get id => goal.id;
  double get currentValue => values.isEmpty ? 0 : values.last.value;

  double get progress => progressAt(null);

  /// Progress between 0 and 1 as it stood at the end of [day].
  double progressAt(Day? day) {
    bool by(Day? done) => done != null && (day == null || !done.isAfter(day));
    if (by(goal.completedDay)) return 1;
    final double raw;
    switch (goal.tracking) {
      case GoalTracking.milestones:
        if (milestones.isEmpty) return 0;
        raw = milestones.where((m) => by(m.completedDay)).length / milestones.length;
      case GoalTracking.tasks:
        if (tasks.isEmpty) return 0;
        raw = tasks.where((t) => by(t.completedDay)).length / tasks.length;
      case GoalTracking.value:
        final target = goal.targetValue ?? 0;
        if (target <= 0) return 0;
        var value = 0.0;
        for (final entry in values) {
          if (day != null && entry.day.isAfter(day)) break;
          value = entry.value;
        }
        raw = value / target;
    }
    return raw.clamp(0, 1).toDouble();
  }
}

class MilestoneDraft {
  const MilestoneDraft({this.id, required this.title, this.dueDay});
  final int? id;
  final String title;
  final Day? dueDay;
}

class GoalDraft {
  const GoalDraft({
    this.id,
    required this.title,
    this.description = '',
    this.horizon = GoalHorizon.short,
    this.tracking = GoalTracking.milestones,
    this.categoryId,
    required this.hue,
    required this.startDay,
    this.endDay,
    this.targetValue,
    this.unit = '',
    this.milestones = const [],
  });

  final int? id;
  final String title;
  final String description;
  final GoalHorizon horizon;
  final GoalTracking tracking;
  final int? categoryId;
  final Hue hue;
  final Day startDay;
  final Day? endDay;
  final double? targetValue;
  final String unit;
  final List<MilestoneDraft> milestones;
}

abstract interface class GoalRepository {
  Stream<List<GoalItem>> watchAll();

  Future<int> save(GoalDraft draft);
  Future<void> setMilestoneDone(int milestoneId, {required bool done});
  Future<void> setValue(int goalId, double value);
  Future<void> setCompleted(int goalId, {required bool completed});
  Future<void> delete(int id);
}
