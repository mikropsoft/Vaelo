import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/journal/domain/journal.dart';

import '../support/test_vault.dart';

void main() {
  late TestVault v;
  setUp(() => v = TestVault());

  Future<List<String>> open() async => [
    for (final question in await v.journal.watchQuestions().first)
      if (!question.isArchived) question.question,
  ];

  test('own questions are answered, sorted and renamed', () async {
    final walk = await v.journal.addQuestion(' Did I walk? ');
    final call = await v.journal.addQuestion('Whom did I call?');
    await v.journal.save(
      JournalDraft(day: v.today, own: {walk: 'Around the lake', call: ' Grandma '}),
    );
    await v.journal.reorderQuestions([call, walk]);
    await v.journal.renameQuestion(walk, 'Where did I walk?');
    final item = (await v.journal.watchAll().first).single;
    expect(
      [for (final own in item.own) (own.question.question, own.answer)],
      [('Whom did I call?', 'Grandma'), ('Where did I walk?', 'Around the lake')],
    );
    expect(item.texts, contains('Grandma'), reason: 'search looks there as well');

    await v.journal.save(JournalDraft(day: v.today, highlight: 'Rain', own: {walk: ''}));
    expect((await v.journal.watchAll().first).single.own, isEmpty);
    await expectLater(v.journal.addQuestion('  '), throwsArgumentError);
  });

  test('a question that was answered is only put aside', () async {
    final walk = await v.journal.addQuestion('Did I walk?');
    final never = await v.journal.addQuestion('Never answered');
    await v.journal.save(JournalDraft(day: v.today, own: {walk: 'Yes'}));
    await v.journal.dropQuestion(walk);
    await v.journal.dropQuestion(never);
    expect(await open(), isEmpty);
    final item = (await v.journal.watchAll().first).single;
    expect((item.own.single.question.isArchived, item.own.single.answer), (true, 'Yes'));
    await v.journal.reviveQuestion(walk);
    expect(await open(), ['Did I walk?']);
  });
}
