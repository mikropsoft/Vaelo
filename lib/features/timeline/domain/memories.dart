import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../tasks/domain/task.dart';
import 'timeline.dart';

/// What stands out of a day in the past.
class Memory {
  const Memory({required this.day, required this.monthsAgo, required this.moments});

  final Day day;

  /// 1 and 6, or whole years.
  final int monthsAgo;
  final List<TimelineMoment> moments;
}

const _mostMemories = 3;
const _mostMoments = 3;

/// The same day a month, half a year and every year ago, as far as something is
/// left of it. Years come first.
List<Memory> memoriesOf(DataSnapshot data) {
  final today = data.today;
  final days = {
    for (final months in [for (var year = 1; year <= 50; year++) 12 * year, 6, 1])
      // Months without this day have nothing to remember.
      if (today.addMonths(-months) case final day when day.day == today.day) day: months,
  };
  final moments =
      buildTimeline(
          DataSnapshot(
            today: today,
            tasks: [
              for (final item in data.tasks)
                if (item.task.priority == TaskPriority.high &&
                    days.containsKey(item.task.completedDay))
                  item,
            ],
            goals: data.goals,
            journal: [
              for (final item in data.journal)
                if (days.containsKey(item.entry.day)) item,
            ],
            notes: data.notes,
            unlocks: data.unlocks,
          ),
          today.at(0),
        )
        ..removeWhere((moment) => !days.containsKey(moment.day))
        ..sort((a, b) => _order.indexOf(a.kind).compareTo(_order.indexOf(b.kind)));
  return [
    for (final MapEntry(key: day, value: months) in days.entries)
      if (moments.where((moment) => moment.day == day).take(_mostMoments).toList()
          case final found when found.isNotEmpty)
        Memory(day: day, monthsAgo: months, moments: found),
  ].take(_mostMemories).toList();
}

const _order = [
  TimelineKind.journal,
  TimelineKind.goal,
  TimelineKind.badge,
  TimelineKind.note,
  TimelineKind.task,
  TimelineKind.habit,
  TimelineKind.focus,
  TimelineKind.money,
];
