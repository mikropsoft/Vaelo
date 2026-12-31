import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/controls.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// What can be done with a note besides writing it, and the user's own
/// questions in the journal.
void main() {
  setUpAll(loadFonts);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);
  List<NoteItem> notes(AppHarness app) => app.container.read(notesProvider).value!;

  Future<int> write(AppHarness app, NoteDraft draft) async => (await app.tester.runAsync(
    () => app.container.read(noteRepositoryProvider).save(draft),
  ))!;

  testWidgets('a text turns into a checklist, and back with one tap', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final id = await write(
      app,
      const NoteDraft(
        kind: NoteKind.text,
        title: 'Shop',
        body: 'Milk\nBread',
        plainText: 'Milk\nBread',
      ),
    );
    await app.go('/notes/$id');
    await app.tap(find.bySemanticsLabel('More options'));
    await app.tap(find.text('Turn into a checklist'));
    expect(find.byType(VCheck), findsNWidgets(2));
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    expect(notes(app).single.note.kind, NoteKind.checklist);
    expect(notes(app).single.checks.map((c) => c.content), ['Milk', 'Bread']);
    await app.tap(find.text('Undo'));
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    expect(find.byType(VCheck), findsNothing);
    expect(
      (notes(app).single.note.kind, notes(app).single.note.plainText),
      (NoteKind.text, 'Milk\nBread'),
    );
    await app.stop();
  });

  testWidgets('done items move down, are cleared and come back', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.checksDoneLast, true),
    );
    final id = await write(
      app,
      const NoteDraft(
        kind: NoteKind.checklist,
        checks: [
          NoteCheckDraft(content: 'Milk'),
          NoteCheckDraft(content: 'Bread'),
          NoteCheckDraft(content: 'Tea'),
        ],
      ),
    );
    await app.go('/notes/$id');
    List<String> lines() => [for (final check in notes(app).single.checks) check.content];
    await app.tap(find.byType(VCheck).at(0));
    await app.tap(find.byType(VCheck).at(0));
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    expect(lines(), ['Tea', 'Milk', 'Bread']);
    await app.tap(find.text('Remove 2 done items'));
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    expect(lines(), ['Tea']);
    await app.tap(find.text('Undo'));
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    expect(lines(), ['Tea', 'Milk', 'Bread']);
    await app.stop();
  });

  testWidgets('items become tasks, and a note is copied', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final id = await write(
      app,
      const NoteDraft(
        kind: NoteKind.checklist,
        title: 'Party',
        tags: ['home'],
        checks: [
          NoteCheckDraft(content: 'Cake'),
          NoteCheckDraft(content: 'Music'),
          NoteCheckDraft(content: 'Lights', done: true),
        ],
      ),
    );
    await app.go('/notes/$id');
    await app.tap(find.bySemanticsLabel('More options'));
    await app.tap(find.text('Make tasks of items'));
    expect(find.text('Lights'), findsOneWidget, reason: 'only in the note itself');
    await app.tap(find.text('Music').last);
    await app.tap(find.text('Done').last);
    final task = app.container.read(tasksProvider).value!.single;
    expect((task.task.title, task.tags.single.name), ('Music', 'home'));

    await app.waitForMessages();
    await app.tap(find.bySemanticsLabel('More options'));
    await app.tap(find.text('Duplicate'));
    expect(notes(app), hasLength(2));
    expect(notes(app).map((n) => (n.note.title, n.checks.length, n.tags.length)).toSet(), {
      ('Party', 3, 1),
    });
    await app.stop();
  });

  testWidgets('addresses in a note can be opened', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/notes/new');
    await tester.enterText(field(1), 'Read https://www.example.org/news.');
    await app.settle();
    expect(find.text('example.org/news'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the journal asks what the user wants to be asked', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/journal/2026-07-22');
    await app.scrollTo(find.bySemanticsLabel('Your own questions'));
    await app.tap(find.bySemanticsLabel('Your own questions'));
    await app.tap(find.text('New question'));
    await tester.enterText(field(0), 'What made me laugh?');
    await app.tap(find.text('Save'));
    await app.tap(find.byType(VSwitch));
    expect(app.container.read(settingsProvider).journalPrompts, isFalse);
    await tester.binding.handlePopRoute();
    await app.settle();
    expect(find.text('What made me laugh?'), findsOneWidget);

    await app.go('/');
    await app.go('/journal/2026-07-22');
    await app.scrollTo(find.text('What made me laugh?'));
    await tester.enterText(field(1), 'A pigeon');
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    final item = app.container.read(journalProvider).value!.single;
    expect(item.own.single.answer, 'A pigeon');
    await app.stop();
  });
}
