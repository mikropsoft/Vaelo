/// A calendar day without a time or zone.
///
/// Arithmetic is done on whole days, so it is immune to daylight saving shifts.
class Day implements Comparable<Day> {
  factory Day(int year, int month, int day) =>
      Day.fromEpoch(DateTime.utc(year, month, day).millisecondsSinceEpoch ~/ _msPerDay);

  const Day.fromEpoch(this.epoch);

  factory Day.of(DateTime moment) {
    final local = moment.toLocal();
    return Day(local.year, local.month, local.day);
  }

  factory Day.parse(String iso) {
    final match = _pattern.firstMatch(iso);
    if (match == null) throw FormatException('Invalid day', iso);
    final day = Day(
      int.parse(match.group(1)!),
      int.parse(match.group(2)!),
      int.parse(match.group(3)!),
    );
    if (day.iso != iso) throw FormatException('Invalid day', iso);
    return day;
  }

  /// For input that may be anything, such as links.
  static Day? tryParse(String iso) {
    try {
      return Day.parse(iso);
    } on FormatException {
      return null;
    }
  }

  /// How many a day has, without those of a change of the clocks.
  static const minutes = 24 * 60;

  static const _msPerDay = Duration.millisecondsPerDay;
  static final _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  final int epoch;

  DateTime get _utc => DateTime.fromMillisecondsSinceEpoch(epoch * _msPerDay, isUtc: true);

  int get year => _utc.year;
  int get month => _utc.month;
  int get day => _utc.day;

  /// 1 = Monday ... 7 = Sunday.
  int get weekday => _utc.weekday;

  String get iso {
    final d = _utc;
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  /// Local midnight, for formatting only.
  DateTime toDateTime() => DateTime(year, month, day);

  DateTime at(int minutes) => DateTime(year, month, day, minutes ~/ 60, minutes % 60);

  Day addDays(int days) => Day.fromEpoch(epoch + days);

  /// Adds months and clamps to the last valid day. [anchor] keeps the intended
  /// day of month when passing through shorter months.
  Day addMonths(int months, {int? anchor}) {
    final total = year * 12 + (month - 1) + months;
    final y = total ~/ 12;
    final m = total % 12 + 1;
    final wanted = anchor ?? day;
    final last = daysInMonth(y, m);
    return Day(y, m, wanted > last ? last : wanted);
  }

  int difference(Day other) => epoch - other.epoch;

  Day startOfWeek([int firstWeekday = DateTime.monday]) =>
      addDays(-((weekday - firstWeekday + 7) % 7));

  Day get startOfMonth => Day(year, month, 1);
  Day get endOfMonth => Day(year, month, daysInMonth(year, month));

  bool isBefore(Day other) => epoch < other.epoch;
  bool isAfter(Day other) => epoch > other.epoch;

  static int daysInMonth(int year, int month) => DateTime.utc(year, month + 1, 0).day;

  static Day min(Day a, Day b) => a.isBefore(b) ? a : b;
  static Day max(Day a, Day b) => a.isAfter(b) ? a : b;

  @override
  int compareTo(Day other) => epoch.compareTo(other.epoch);

  @override
  bool operator ==(Object other) => other is Day && other.epoch == epoch;

  @override
  int get hashCode => epoch.hashCode;

  @override
  String toString() => iso;
}

/// An inclusive span of days.
class DayRange {
  const DayRange(this.start, this.end);

  DayRange.single(Day day) : this(day, day);

  DayRange.week(Day day, [int firstWeekday = DateTime.monday])
    : this(day.startOfWeek(firstWeekday), day.startOfWeek(firstWeekday).addDays(6));

  DayRange.month(Day day) : this(day.startOfMonth, day.endOfMonth);

  final Day start;
  final Day end;

  int get length => end.difference(start) + 1;

  bool contains(Day day) => !day.isBefore(start) && !day.isAfter(end);

  /// The Monday that stands for this week in storage, whatever day weeks begin
  /// on. That way a changed setting never loses a review.
  Day get weekKey => start.addDays(3).startOfWeek();

  Iterable<Day> get days sync* {
    for (var i = 0; i < length; i++) {
      yield start.addDays(i);
    }
  }

  /// The equally long span directly before this one.
  DayRange get previous => DayRange(start.addDays(-length), start.addDays(-1));

  @override
  bool operator ==(Object other) =>
      other is DayRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => '$start..$end';
}
