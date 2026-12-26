import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/features/settings/domain/backup_history.dart';

void main() {
  test('a year of daily copies leaves the newest of each time', () {
    final folder = <String>{'holiday.jpg', 'vaelo-backup-2026-01-01.json', 'vaelo-auto-x.json'};
    final own = {...folder};
    var day = Day(2026, 1, 1);
    for (; !day.isAfter(Day(2026, 12, 31)); day = day.addDays(1)) {
      folder
        ..add(BackupHistory.nameFor(day, 'json'))
        ..removeAll(BackupHistory.outdated(folder));
      expect(folder, contains(BackupHistory.nameFor(day, 'json')));
    }
    expect(folder, containsAll(own), reason: 'only its own copies are deleted');
    final copies = folder.difference(own).toList()..sort();
    // Thursday the 31st: a week, the Sundays before it, and the ends of months.
    expect(copies, [
      for (final date in [
        '2026-07-31', '2026-08-31', '2026-09-30', '2026-10-31', '2026-11-30', //
        '2026-12-13', '2026-12-20', '2026-12-25', '2026-12-26', '2026-12-27',
        '2026-12-28', '2026-12-29', '2026-12-30', '2026-12-31',
      ])
        'vaelo-auto-$date.json',
    ]);
  });

  test('copies with and without a password belong together', () {
    final names = [
      for (var day = 1; day <= 9; day++)
        BackupHistory.nameFor(Day(2026, 6, day), day.isEven ? 'vaelo' : 'json'),
    ];
    // The 2nd is a Tuesday. The week before ends with the 31st of May.
    expect(BackupHistory.outdated(names), [names[0], names[1]]);
    expect(BackupHistory.outdated(const []), isEmpty);
  });
}
