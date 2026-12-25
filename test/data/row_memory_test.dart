import 'package:flutter_test/flutter_test.dart';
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

  test('a restored backup replaces what was read before', () async {
    final v = TestVault();
    final id = await v.tasks.save(const TaskDraft(title: 'Then'));
    final backup = await v.backup.export();
    await v.tasks.setDone(id, done: true);
    expect((await v.tasks.watchAll().first).single.task.isDone, isTrue);
    expect(await v.totalXp(), greaterThan(0));
    await v.backup.restore(backup);
    expect((await v.tasks.watchAll().first).single.task.isDone, isFalse);
    expect(await v.totalXp(), 0);
  });
}
