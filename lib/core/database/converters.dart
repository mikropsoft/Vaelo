import 'package:drift/drift.dart';

import '../../features/habits/domain/habit.dart';
import '../../features/tasks/domain/recurrence.dart';
import '../domain/day.dart';

/// Days are stored as `yyyy-MM-dd`, which also sorts correctly as text.
class DayConverter extends TypeConverter<Day, String> {
  const DayConverter();

  /// Thousands of rows share a few days, and reading one takes a while.
  static final _known = <String, Day>{};

  @override
  Day fromSql(String fromDb) {
    final known = _known[fromDb];
    if (known != null) return known;
    if (_known.length >= 5000) _known.clear();
    return _known[fromDb] = Day.parse(fromDb);
  }

  @override
  String toSql(Day value) => value.iso;
}

/// Several days as `2026-01-05,2026-01-12`; none at all is stored as null.
class DaySetConverter extends TypeConverter<Set<Day>, String?> {
  const DaySetConverter();

  @override
  Set<Day> fromSql(String? fromDb) =>
      fromDb == null ? const {} : {for (final iso in fromDb.split(',')) Day.parse(iso)};

  @override
  String? toSql(Set<Day> value) =>
      value.isEmpty ? null : (value.toList()..sort()).map((day) => day.iso).join(',');
}

class RecurrenceConverter extends TypeConverter<Recurrence, String> {
  const RecurrenceConverter();

  @override
  Recurrence fromSql(String fromDb) => Recurrence.decode(fromDb);

  @override
  String toSql(Recurrence value) => value.encode();
}

/// Several times before something is due, in minutes, as `60,1440`.
class OffsetsConverter extends TypeConverter<List<int>, String> {
  const OffsetsConverter();

  @override
  List<int> fromSql(String fromDb) =>
      fromDb.isEmpty ? const [] : [for (final part in fromDb.split(',')) int.parse(part)];

  @override
  String toSql(List<int> value) => value.join(',');
}

class HabitScheduleConverter extends TypeConverter<HabitSchedule, String> {
  const HabitScheduleConverter();

  @override
  HabitSchedule fromSql(String fromDb) => HabitSchedule.decode(fromDb);

  @override
  String toSql(HabitSchedule value) => value.encode();
}
