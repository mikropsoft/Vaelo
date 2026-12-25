import 'package:timezone/data/latest_10y.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// What the clock of this phone shows at [time] in [zone], such as
/// "Europe/Berlin". Null for a zone that is not known.
DateTime? clockOfZone(DateTime time, String zone) {
  if (!tz.timeZoneDatabase.isInitialized) tz_data.initializeTimeZones();
  final place = tz.timeZoneDatabase.locations[zone];
  if (place == null) return null;
  final there = tz.TZDateTime(place, time.year, time.month, time.day, time.hour, time.minute);
  return DateTime.fromMillisecondsSinceEpoch(there.millisecondsSinceEpoch);
}
