import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/database/tag_store.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/domain/task_filters.dart';

import '../support/test_vault.dart';

void main() {
  late TestVault v;
  late TagStore tags;
  setUp(() {
    v = TestVault();
    tags = TagStore(v.db);
  });

  Future<Map<String, (int, int)>> uses() async => {
    for (final use in await tags.watchUses().first) use.tag.name: (use.tasks, use.notes),
  };
  Future<int> idOf(String name) async =>
      (await tags.watchUses().first).firstWhere((use) => use.tag.name == name).tag.id;

  test('tags are renamed, merged and removed everywhere', () async {
    await v.tasks.save(const TaskDraft(title: 'Paint', tags: ['house', 'home']));
    await v.tasks.save(const TaskDraft(title: 'Rent', tags: ['house']));
    await v.notes.save(const NoteDraft(kind: NoteKind.text, title: 'Colours', tags: ['house']));
    expect(await uses(), {'home': (1, 0), 'house': (2, 1)});

    await tags.merge(await idOf('house'), into: await idOf('home'));
    expect(await uses(), {'home': (2, 1)});
    await tags.rename(await idOf('home'), ' Flat ');
    expect((await v.tasks.watchAll().first).expand((t) => t.tags).map((t) => t.name).toSet(), {
      'Flat',
    });
    await tags.remove(await idOf('Flat'));
    expect(await uses(), isEmpty);
    expect(await v.notes.watchAll().first, hasLength(1));
  });

  test('a saved filter goes along with its tag', () {
    const saved = SavedFilter('Work', TaskFilter(tags: {'desk', 'mail'}));
    expect(saved.withTag('desk', 'office').filter.tags, {'mail', 'office'});
    expect(saved.withTag('desk', null).filter.tags, {'mail'});
    expect(saved.withTag('other', 'x'), same(saved));
  });
}
