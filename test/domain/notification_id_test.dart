import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/reminders.dart';
import 'package:vaelo/core/notifications/notification_id.dart';

void main() {
  test('no two notifications share a number', () {
    final today = Day(2026, 12, 31);
    final seen = <int, String>{};
    void add(int id, String name) {
      expect(seen[id], isNull, reason: '$name has the number of ${seen[id]}');
      expect(id, lessThan(1 << 31), reason: '$name does not fit into what Android takes');
      seen[id] = name;
    }

    for (final id in [1, 2, 63, 64, 65, 700, 9000]) {
      for (var index = 0; index < mostReminders; index++) {
        add(NotificationId.task(id, index), 'task $id.$index');
        for (final day in [today, today.addDays(1), today.addDays(63)]) {
          add(NotificationId.event(id, day, index), 'event $id.$index ${day.iso}');
          add(NotificationId.habit(id, day, index), 'habit $id.$index ${day.iso}');
        }
      }
      add(NotificationId.subscription(id), 'subscription $id');
      add(NotificationId.goal(id, 0), 'goal $id');
      add(NotificationId.goal(id, 1), 'goal $id later');
      add(NotificationId.milestone(id), 'milestone $id');
      add(NotificationId.budget(id), 'budget $id');
    }
    for (var i = 0; i < 60; i++) {
      final day = today.addDays(i);
      add(NotificationId.journal(day), 'journal ${day.iso}');
      add(NotificationId.review(day), 'review ${day.iso}');
      add(NotificationId.summary(day), 'summary ${day.iso}');
    }
    add(NotificationId.budget(null), 'the whole budget');
    add(NotificationId.backup, 'backup');
    add(NotificationId.focusEnd, 'focus');
    add(NotificationId.focusLive, 'running focus');
    add(NotificationId.breakEnd, 'break');

    final planned = {
      for (final MapEntry(:key, :value) in seen.entries)
        if (!NotificationId.isPlanned(key)) value.split(' ').first,
    };
    expect(planned, {'budget', 'the', 'focus', 'running', 'break'});
    for (final id in seen.keys.toList()) {
      expect(NotificationId.isSnoozed(id), isFalse);
      if (NotificationId.isPlanned(id)) add(NotificationId.snoozed(id), 'snoozed ${seen[id]}');
    }
  });
}
