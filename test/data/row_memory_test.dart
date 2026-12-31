import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  test('only tasks that changed are read into new objects', () async {
    final v = TestVault();
    final first = await v.tasks.save(const TaskDraft(title: 'One'));
    await v.tasks.save(const TaskDraft(title: 'Two'));
    Future<Map<String, Task>> read() async => {
      for (final item in await v.tasks.watchAll().first) item.task.title: item.task,
    };

    final before = await read();
    await v.tasks.setDone(first, done: true);
    final after = await read();
    expect(after['One']!.isDone, isTrue);
    expect(before['One']!.isDone, isFalse);
    expect(after['Two'], same(before['Two']));
  });

  test('habit records, money and focus are read the same way', () async {
    final v = TestVault();
    final habit = await v.habits.save(
      HabitDraft(name: 'Read', hue: Hue.leaf, icon: 'book', startDay: v.today.addDays(-9)),
    );
    for (final day in [v.today, v.today.addDays(-2), v.today.addDays(-1)]) {
      await v.habits.setCount(habit, day, 1);
      await v.finance.saveEntry(LedgerDraft(kind: EntryKind.expense, amount: 5000, day: day));
    }
    final logs = await v.habits.watchLogs().first;
    final entries = await v.finance.watchEntries().first;
    expect([for (final log in logs) v.today.difference(log.day)], [2, 1, 0]);
    expect([for (final entry in entries) v.today.difference(entry.day)], [0, 1, 2]);

    await v.habits.setCount(habit, v.today, 2);
    final after = await v.habits.watchLogs().first;
    expect(after.first, same(logs.first));
    expect(after.last.count, 2);
    await v.finance.deleteEntry(entries.first.id);
    final left = await v.finance.watchEntries().first;
    expect(left, [same(entries[1]), same(entries[2])]);
  });

  test('a restored backup replaces what was read before', () async {
    final v = TestVault();
    final id = await v.tasks.save(const TaskDraft(title: 'Then'));
    final backup = await v.backup.exportText();
    await v.tasks.setDone(id, done: true);
    expect((await v.tasks.watchAll().first).single.task.isDone, isTrue);
    expect(await v.totalXp(), greaterThan(0));
    await v.backup.restoreText(backup);
    expect((await v.tasks.watchAll().first).single.task.isDone, isFalse);
    expect(await v.totalXp(), 0);
  });
}
