import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/app_lock.dart';
import 'package:vaelo/core/database/sealed_backup.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/system_bridge.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// What protects the data: saving, backups and the lock.
void main() {
  setUpAll(loadFonts);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);
  Finder label(String text) => find.bySemanticsLabel(text);

  Future<void> sql(AppHarness app, String statement) =>
      app.tester.runAsync(() => app.db.customStatement(statement));
  Future<void> breakTable(AppHarness app, String event, String table) => sql(
    app,
    'CREATE TRIGGER broken BEFORE $event ON $table '
    "BEGIN SELECT RAISE(ABORT, 'disk full'); END",
  );
  Future<void> repair(AppHarness app) => sql(app, 'DROP TRIGGER broken');
  Future<void> pause(AppHarness app, int seconds) async {
    await app.tester.pump(Duration(seconds: seconds));
    await app.settle();
  }

  testWidgets('a note is kept although saving failed for a moment', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    String stored() => app.container.read(notesProvider).value!.single.note.plainText;
    await app.go('/notes/new');
    await tester.enterText(field(1), 'one');
    await pause(app, 1);
    await app.dismissCelebrations();
    expect(stored(), 'one');
    await breakTable(app, 'UPDATE', 'notes');
    await tester.enterText(field(1), 'one two');
    await pause(app, 1);
    expect(find.text('Not saved yet. Vaelo keeps trying.'), findsWidgets);
    expect(stored(), 'one');
    await repair(app);
    await pause(app, 5);
    expect(stored(), 'one two', reason: 'it is tried again without any typing');
    await tester.enterText(field(1), 'one two three');
    await pause(app, 1);
    expect(stored(), 'one two three');
    await app.stop();
  });

  testWidgets('the journal is kept although saving failed for a moment', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/journal/2026-07-22');
    await tester.enterText(field(0), 'one');
    await pause(app, 1);
    await app.dismissCelebrations();
    await breakTable(app, 'UPDATE', 'journal_entries');
    await tester.enterText(field(0), 'one two');
    await pause(app, 1);
    await repair(app);
    await tester.enterText(field(0), 'one two three');
    await pause(app, 1);
    final entry = app.container.read(journalProvider).value!.single.entry;
    expect(entry.highlight, 'one two three');
    await app.stop();
  });

  testWidgets('an editor says that saving failed and can try again', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/tasks');
    await app.tap(label('New task').first);
    await tester.enterText(field(0), 'Buy bread');
    await breakTable(app, 'INSERT', 'tasks');
    await app.tap(find.text('Save').last);
    expect(find.text('That could not be saved. Please try again.'), findsOneWidget);
    expect(app.container.read(tasksProvider).value, isEmpty);
    await repair(app);
    await app.tap(find.text('Save').last);
    expect(app.container.read(tasksProvider).value!.single.task.title, 'Buy bread');
    expect(find.text('Save'), findsNothing);
    await app.stop();
  });

  testWidgets('a backup with a password travels to another phone', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.go('/settings/data');
    expect(find.text('No backup yet'), findsOneWidget);
    await app.tap(find.text('Create backup'));
    await tester.enterText(field(0), 'short');
    await app.tap(find.text('Save with password'));
    expect(find.text('Use at least 8 characters'), findsOneWidget);
    await tester.enterText(field(0), "it's a secret");
    await app.tap(find.text('Save with password'));
    expect(find.text('The two passwords are different'), findsOneWidget);
    await tester.enterText(field(1), "it's a secret");
    await app.tap(find.text('Save with password'));
    await _wait(app, () => app.files.saved.isNotEmpty);
    final MapEntry(key: name, value: file) = app.files.saved.entries.single;
    expect(name, 'vaelo-backup-2026-07-22.vaelo');
    expect(SealedBackup.isSealed(file), isTrue);
    expect(latin1.decode(file), isNot(contains('Climbing gym')));
    expect(app.container.read(settingsProvider).lastBackup, Day(2026, 7, 22));
    expect(app.folder.listSync(), isEmpty, reason: 'no copy stays behind');
    final tasks = app.container.read(tasksProvider).value!.length;
    await app.stop();

    final other = await AppHarness.start(tester, now: _now);
    other.files.next = file;
    await other.go('/settings/data');
    await other.tap(find.text('Restore backup'));
    await tester.enterText(field(0), 'wrong password');
    await other.tap(find.text('Open'));
    await _wait(
      other,
      () => find.text('That password does not open this backup.').evaluate().isNotEmpty,
    );
    await other.tap(find.text('Restore backup'));
    await tester.enterText(field(0), "it's a secret");
    await other.tap(find.text('Open'));
    await _wait(other, () => find.text('Restore this backup?').evaluate().isNotEmpty);
    await other.tap(find.text('Restore').last);
    await other.settle();
    expect(other.container.read(tasksProvider).value, hasLength(tasks));

    await other.tap(find.text('Undo the last restore'));
    await other.tap(find.text('Restore').last);
    await other.settle();
    expect(other.container.read(tasksProvider).value, isEmpty);
    await other.stop();
  });

  testWidgets('a backup without a password is a readable file', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/settings/data');
    await app.tap(find.text('Create backup'));
    await app.tap(find.text('Save without password'));
    final MapEntry(key: name, value: file) = app.files.saved.entries.single;
    expect(name, 'vaelo-backup-2026-07-22.json');
    expect(jsonDecode(utf8.decode(file)), isA<Map<String, dynamic>>());

    app.files.next = Uint8List.fromList([255, 254, 0, 1]);
    await app.tap(find.text('Restore backup'));
    expect(find.text('This file is not a Vaelo backup.'), findsOneWidget);
    await app.stop();
  });

  test('a sealed file that was cut off or changed is refused', () async {
    final folder = Directory.systemTemp.createTempSync('vaelo_sealed');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = await SealedBackup.seal('{"a": "äöü 漢字"}', 'pass word', folder);
    expect(await SealedBackup.open(file, 'pass word', folder), '{"a": "äöü 漢字"}');
    for (final broken in [
      Uint8List.sublistView(file, 0, file.length ~/ 2),
      Uint8List.fromList(file)..fillRange(file.length - 200, file.length, 7),
    ]) {
      await expectLater(
        SealedBackup.open(broken, 'pass word', folder),
        throwsA(isA<BackupFailure>()),
      );
    }
    expect(folder.listSync(), isEmpty);
  });

  group('the lock', () {
    const locked = AppSettings(onboarded: true, appLock: true);
    void leave(AppHarness app) {
      app.tester.binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
        ..handleAppLifecycleStateChanged(AppLifecycleState.paused);
    }

    Future<void> comeBack(AppHarness app, Duration after) async {
      app.now = app.now.add(after);
      app.tester.binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await app.settle();
    }

    final closed = find.text('Vaelo is locked');

    testWidgets('closes after a while away and keeps what was open', (tester) async {
      final app = await AppHarness.start(tester, now: _now, settings: locked);
      expect(app.system.asked, 1);
      expect(closed, findsNothing);
      await app.go('/tasks');
      await app.tap(label('New task').first);
      await tester.enterText(field(0), 'Half a tho');

      leave(app);
      await comeBack(app, AppLock.grace - const Duration(seconds: 1));
      expect((app.system.asked, closed.evaluate().length), (1, 0));

      app.system.answer = UnlockResult.cancelled;
      leave(app);
      await comeBack(app, AppLock.grace);
      expect((app.system.asked, closed.evaluate().length), (2, 1));
      expect(find.text('Half a tho'), findsNothing);
      await tester.binding.handlePopRoute();
      await app.settle();
      expect(closed, findsOneWidget);

      app.system.answer = UnlockResult.opened;
      await app.tap(find.text('Unlock'));
      expect(closed, findsNothing);
      expect(find.text('Half a tho'), findsOneWidget);
      await app.stop();
    });

    testWidgets('covers what a reminder opens', (tester) async {
      final app = await AppHarness.start(tester, now: _now, settings: locked, samples: true);
      app.system.answer = UnlockResult.cancelled;
      leave(app);
      await comeBack(app, const Duration(hours: 1));
      app.gateway.onOpen!('/finance/subscriptions');
      await app.settle();
      expect(find.text('Climbing gym').hitTestable(), findsNothing);
      app.system.answer = UnlockResult.opened;
      await app.tap(find.text('Unlock'));
      expect(find.text('Climbing gym'), findsOneWidget);
      await app.stop();
    });

    testWidgets('goes away with the lock of the phone', (tester) async {
      final app = await AppHarness.start(tester, now: _now, settings: locked);
      app.system.screenLock = false;
      leave(app);
      await comeBack(app, const Duration(hours: 1));
      expect(closed, findsNothing);
      expect(app.container.read(settingsProvider).appLock, isFalse);
      expect(
        find.text('The app lock is off because this phone has no screen lock any more.'),
        findsOneWidget,
      );
      await app.stop();
    });

    testWidgets('is only turned on after it has worked once', (tester) async {
      final app = await AppHarness.start(tester, now: _now);
      bool on() => app.container.read(settingsProvider).appLock;
      await app.go('/settings');
      await app.scrollTo(find.text('App lock'));
      app.system.screenLock = false;
      await app.tap(find.text('App lock'));
      expect(find.text('Set up a screen lock for your phone first.'), findsOneWidget);
      expect(on(), isFalse);
      app.system
        ..screenLock = true
        ..answer = UnlockResult.cancelled;
      await app.tap(find.text('App lock'));
      expect(on(), isFalse);
      app.system.answer = UnlockResult.opened;
      await app.tap(find.text('App lock'));
      expect(on(), isTrue);
      expect(app.system.contentHidden, isTrue, reason: 'a lock without it shows the content');
      await app.stop();
    });
  });

  testWidgets('a deleted task comes back with one tap', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    late int id;
    await tester.runAsync(() async {
      id = await app.container
          .read(taskRepositoryProvider)
          .save(const TaskDraft(title: 'Call Mum'));
    });
    await app.settle();
    await app.go('/tasks/$id');
    await app.tap(label('Delete'));
    await app.tap(find.text('Delete').last);
    expect(app.container.read(tasksProvider).value, isEmpty);
    await app.tap(find.text('Undo'));
    expect(app.container.read(tasksProvider).value!.single.id, id);

    await app.go('/tasks/$id');
    await app.tap(label('Delete'));
    await app.tap(find.text('Delete').last);
    await app.go('/settings/trash');
    expect(find.text('Call Mum'), findsOneWidget);
    await app.tap(label('Restore: Call Mum'));
    expect(app.container.read(tasksProvider).value!.single.id, id);
    expect(find.text('Nothing here'), findsOneWidget);
    await app.stop();
  });
}

/// Waits for work in another isolate.
Future<void> _wait(AppHarness app, bool Function() done) async {
  for (var i = 0; i < 100 && !done(); i++) {
    await app.settle(2);
  }
  expect(done(), isTrue);
}
