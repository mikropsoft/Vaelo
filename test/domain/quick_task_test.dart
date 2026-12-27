import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/features/tasks/domain/quick_task.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

void main() {
  test('a line tells the time, the tags and the priority of a task', () {
    final quick = QuickTask.read('  Süt al 18:30  #ev #Alışveriş !! ');
    expect(quick.title, 'Süt al');
    expect(quick.minutes, 18 * 60 + 30);
    expect(quick.tags, ['ev', 'Alışveriş']);
    expect(quick.priority, TaskPriority.medium);
    expect(quick.isPlain, isFalse);
  });

  test('times are read the way people write them', () {
    int? minutes(String time) => QuickTask.read('Call $time').minutes;
    expect(minutes('7:05'), 7 * 60 + 5);
    expect(minutes('18h30'), 18 * 60 + 30);
    expect(minutes('6:30pm'), 18 * 60 + 30);
    expect(minutes('6:30 PM'), 18 * 60 + 30);
    expect(minutes('6:30 p.m.'), 18 * 60 + 30);
    expect(minutes('9am'), 9 * 60);
    expect(minutes('12am'), 0);
    expect(minutes('١٨:٣٠'), 18 * 60 + 30);
    expect(minutes('१८:३०'), 18 * 60 + 30);
    expect(minutes('18:30,'), 18 * 60 + 30);
    expect(minutes('6:30 pm'), QuickTask.read('Call 6:30 pm Ada').minutes);
    expect(QuickTask.read('Call 6:30 pm Ada').title, 'Call Ada');
    for (final other in ['24:00', '9:60', '3', '18h', '1:234', '13pm', '10:00-11:00']) {
      expect(minutes(other), isNull, reason: other);
      expect(QuickTask.read('Call $other').title, 'Call $other');
    }
  });

  test('what only looks like a sign stays in the title', () {
    for (final line in ['Fix issue #1', 'Really!', 'a#b', 'Pay 12.50', '#', '!!!!']) {
      final quick = QuickTask.read(line);
      expect((quick.title, quick.isPlain), (line, true), reason: line);
    }
    expect(QuickTask.read('#home !').title, '#home !', reason: 'there is nothing else');
    expect(QuickTask.read('Train 8:00 9:00').title, 'Train 9:00');
    expect(QuickTask.read('Tidy #home #Home').tags, ['home']);
    expect(QuickTask.read('').title, isEmpty);
  });

  test('a time alone means the next time it comes', () {
    final quick = QuickTask.read('Call 14:00');
    expect(quick.dayAfter(DateTime(2026, 7, 22, 13, 59)), Day(2026, 7, 22));
    expect(quick.dayAfter(DateTime(2026, 7, 22, 14)), Day(2026, 7, 23));
  });
}
