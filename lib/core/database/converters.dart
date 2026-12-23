import 'package:drift/drift.dart';

import '../../features/habits/domain/habit.dart';
import '../../features/tasks/domain/recurrence.dart';
import '../domain/day.dart';

/// Days are stored as `yyyy-MM-dd`, which also sorts correctly as text.
class DayConverter extends TypeConverter<Day, String> {
  const DayConverter();

  @override
  Day fromSql(String fromDb) => Day.parse(fromDb);

  @override
  String toSql(Day value) => value.iso;
}

class RecurrenceConverter extends TypeConverter<Recurrence, String> {
  const RecurrenceConverter();

  @override
  Recurrence fromSql(String fromDb) => Recurrence.decode(fromDb);

  @override
  String toSql(Recurrence value) => value.encode();
}

class HabitScheduleConverter extends TypeConverter<HabitSchedule, String> {
  const HabitScheduleConverter();

  @override
  HabitSchedule fromSql(String fromDb) => HabitSchedule.decode(fromDb);

  @override
  String toSql(HabitSchedule value) => value.encode();
}
