import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/upkeep.dart';
import 'package:vaelo/core/database/sealed_backup.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/system_bridge.dart';
import 'package:vaelo/features/settings/data/auto_backup.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// Copies that make themselves, and everything that asks for the owner first.
void main() {
  setUpAll(loadFonts);
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);
  Future<void> wait(AppHarness app, bool Function() done) async {
    for (var i = 0; i < 100 && !done(); i++) {
      await app.settle(2);
    }
    expect(done(), isTrue);
  }

  /// Runs [work] like the app does, between frames.
  Future<T> through<T>(AppHarness app, Future<T> Function() work) async {
    T? result;
    unawaited(work().then((value) => result = value));
    await wait(app, () => result != null);
    return result as T;
  }

  Future<void> addTask(AppHarness app, String title) => app.tester.runAsync(
    () => app.container.read(taskRepositoryProvider).save(TaskDraft(title: title)),
  );

  /// Turns the automatic backup on in the folder [name].
  Future<void> turnOn(AppHarness app, String name) async {
    app.folders.next = (folder: 'content://$name', name: name);
    await app.go('/settings/data');
    await app.tap(find.text('Automatic backup'));
    await app.tap(find.text('Save without password'));
  }

  testWidgets('a copy is saved every day and the oldest ones go', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    Iterable<String> copies() => app.folders.folders['content://Copies']!.keys;
    app.folders.folders['content://Copies'] = {'holiday.jpg': utf8.encode('mine')};
    await addTask(app, 'First');
    await turnOn(app, 'Copies');
    expect(find.text('Automatic backup is on'), findsOneWidget);
    expect(copies(), contains('vaelo-auto-2026-07-22.json'));
    expect(
      find.text('Every day in “Copies”. Copies of the last days, weeks and months are kept.'),
      findsOneWidget,
    );
    expect(app.container.read(settingsProvider).lastBackup, Day(2026, 7, 22));

    for (var i = 0; i < 9; i++) {
      await addTask(app, 'Day $i');
      await app.restart(after: const Duration(days: 1));
      await tester.pump(const Duration(seconds: 5));
      await app.settle();
    }
    expect(copies(), hasLength(8));
    expect(copies(), contains('holiday.jpg'), reason: 'only its own copies are deleted');
    expect(copies().where((n) => n.startsWith('vaelo')).first, 'vaelo-auto-2026-07-25.json');
    final last = utf8.decode(
      app.folders.folders['content://Copies']!['vaelo-auto-2026-07-31.json']!,
    );
    expect(last, contains('First'));

    await app.go('/settings/data');
    await app.tap(find.text('Automatic backup'));
    await app.tap(find.text('Turn off'));
    expect(app.folders.released, ['content://Copies']);
    expect(copies(), hasLength(8), reason: 'the copies belong to the user');
    await app.stop();
  });

  testWidgets('copies are saved while nobody opens the app', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await turnOn(app, 'Night');
    final upkeep = app.container.read(upkeepProvider);
    Future<void> run() => through(app, () => upkeep.run().then((_) => true));
    app.now = _now.add(const Duration(days: 1));
    await run();
    expect(app.folders.folders['content://Night'], hasLength(1), reason: 'nothing is new');
    expect(app.container.read(settingsProvider).lastBackup, Day(2026, 7, 23));
    app.folders.folders['content://Night']!.clear();
    app.now = _now.add(const Duration(days: 1, hours: 24));
    await run();
    expect(app.folders.folders['content://Night'], hasLength(1), reason: 'the copy was gone');
    await addTask(app, 'New');
    app.now = _now.add(const Duration(days: 3));
    await run();
    expect(app.folders.folders['content://Night'], hasLength(2));

    app.folders.broken = true;
    app.now = _now.add(const Duration(days: 4));
    await run();
    final backup = app.container.read(autoBackupProvider.notifier);
    expect(app.container.read(autoBackupProvider).value!.failedDay, Day(2026, 7, 26));
    expect(await through(app, backup.mayTell), isTrue);
    expect(await through(app, backup.mayTell), isFalse, reason: 'once a day');
    app.now = _now.add(const Duration(days: 5));
    expect(await through(app, backup.mayTell), isTrue);
    expect(app.container.read(autoBackupProvider).value!.failedDay, Day(2026, 7, 26));
    await app.stop();
  });

  testWidgets('a password seals the copies', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.folders.next = (folder: 'content://Safe', name: 'Safe');
    await app.go('/settings/data');
    await app.tap(find.text('Automatic backup'));
    await tester.enterText(field(0), 'a long secret');
    await tester.enterText(field(1), 'a long secret');
    await app.tap(find.text('Save with password'));
    await wait(app, () => find.text('Automatic backup is on').evaluate().isNotEmpty);
    await addTask(app, 'New');
    await app.restart(after: const Duration(days: 1));
    await tester.pump(const Duration(seconds: 5));
    final folder = app.folders.folders['content://Safe']!;
    await wait(app, () => folder.length == 2);
    expect(folder.keys.last, 'vaelo-auto-2026-07-23.vaelo');
    expect(folder.values.every(SealedBackup.isSealed), isTrue);
    final state = File('${app.folder.path}/${AutoBackup.fileName}').readAsStringSync();
    expect(state, isNot(contains('a long secret')));
    await app.stop();
  });

  testWidgets('a folder that is gone is mentioned once a day', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    const message = 'The automatic backup could not be saved. Please check the folder.';
    await turnOn(app, 'Card');
    app.folders.broken = true;
    await app.restart(after: const Duration(days: 1));
    await tester.pump(const Duration(seconds: 5));
    await app.settle(4);
    expect(find.text(message), findsOneWidget);
    await app.restart(after: const Duration(minutes: 10));
    await tester.pump(const Duration(seconds: 5));
    await app.settle(4);
    expect(find.text(message), findsNothing);
    await app.go('/settings/data');
    expect(find.text('The last copy could not be saved'), findsOneWidget);

    app.folders.next = (folder: 'content://Broken', name: 'Broken');
    await app.tap(find.text('Automatic backup'));
    await app.tap(find.text('Change folder or password'));
    await app.tap(find.text('Save without password'));
    expect(
      find.text('Vaelo cannot save anything in this folder. Please choose another one.'),
      findsOneWidget,
    );
    expect(app.container.read(autoBackupProvider).value!.name, 'Card');

    app.folders.broken = false;
    await app.tap(find.text('Automatic backup'));
    await app.tap(find.text('Save a copy now'));
    expect(app.folders.folders['content://Card'], hasLength(2));
    expect(app.container.read(autoBackupProvider).value!.failedDay, isNull);
    await app.stop();
  });

  testWidgets('a lost folder says so until it is chosen again', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await turnOn(app, 'Copies');
    File('${app.folder.path}/${AutoBackup.fileName}').writeAsStringSync('{"folder":"cont');
    await app.restart(after: const Duration(days: 1));
    await tester.pump(const Duration(seconds: 5));
    await app.waitForMessages();
    await app.go('/settings/data');
    const lost = 'The automatic backup has stopped. Please set it up again.';
    expect(find.text(lost), findsOneWidget);
    await turnOn(app, 'Other');
    expect(find.text(lost), findsNothing);
    expect(app.folders.folders['content://Other'], hasLength(1));
    await app.stop();
  });

  testWidgets('erasing everything also stops the copies', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await addTask(app, 'First');
    await turnOn(app, 'Copies');
    final aside = File('${app.folder.path}/vaelo-aside-1.db')..createSync();
    await app.scrollTo(find.text('Delete all data'));
    await app.tap(find.text('Delete all data'));
    await app.tap(find.text('Delete all').last);
    await app.tap(find.text('Delete all').last);
    await app.settle();
    expect(app.container.read(autoBackupProvider).value, isNull);
    expect(app.folders.folders['content://Copies'], hasLength(1));
    expect(aside.existsSync(), isFalse);
    await app.stop();
  });

  testWidgets('with the lock on, nothing leaves without the owner', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      samples: true,
      settings: AppSettings().having(Setting.onboarded, true).having(Setting.appLock, true),
    );
    await turnOn(app, 'Kept');
    app.folders.next = (folder: 'content://Copies', name: 'Copies');
    app.files.next = File('test/fixtures/backup_v2.json').readAsBytesSync();
    await app.waitForMessages();
    app.system.answer = UnlockResult.cancelled;

    // Whoever holds the phone could otherwise replace or stop everything.
    final tasks = app.container.read(tasksProvider).value!.length;
    await app.tap(find.text('Restore backup'));
    await app.tap(find.text('Done').last);
    await app.tap(find.text('Restore').last);
    expect(app.container.read(tasksProvider).value, hasLength(tasks));
    await app.tap(find.text('Automatic backup'));
    await app.tap(find.text('Turn off'));
    expect(app.container.read(autoBackupProvider).value!.name, 'Kept');
    await app.tap(find.text('Automatic backup'));
    await app.tap(find.text('Change folder or password'));
    expect(find.byType(EditableText), findsNothing);
    await app.tap(find.text('Automatic backup'));
    app.system.answer = UnlockResult.opened;
    await app.tap(find.text('Turn off'));
    expect(app.container.read(autoBackupProvider).value, isNull);
    app.folders.folders.clear();
    app.system.answer = UnlockResult.cancelled;

    for (final action in [
      'Create backup',
      'Automatic backup',
      'Habit records',
      'Notes',
      'Export calendar',
      'Delete all data',
    ]) {
      final asked = app.system.asked;
      await app.scrollTo(find.text(action));
      await app.tap(find.text(action));
      expect(app.system.asked, asked + 1, reason: action);
      expect(find.byType(EditableText), findsNothing, reason: action);
      expect(find.text('Delete everything?'), findsNothing);
    }
    expect(app.files.saved, isEmpty);
    expect(app.folders.folders, isEmpty);

    await app.go('/settings');
    await app.scrollTo(find.text('App lock'));
    await app.tap(find.text('App lock'));
    expect(app.container.read(settingsProvider).appLock, isTrue);
    app.system.answer = UnlockResult.opened;
    await app.tap(find.text('App lock'));
    expect(app.container.read(settingsProvider).appLock, isFalse);

    await app.go('/settings/data');
    final asked = app.system.asked;
    await app.scrollTo(find.text('Habit records'));
    await app.tap(find.text('Habit records'));
    expect(app.system.asked, asked, reason: 'without the lock there is nothing to ask');
    expect(app.files.saved, hasLength(1));
    await app.stop();
  });

  testWidgets('the lock waits as long as it is told to', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings().having(Setting.onboarded, true).having(Setting.appLock, true),
    );
    await app.go('/settings');
    await app.scrollTo(find.text('Lock after'));
    await app.tap(find.text('Lock after'));
    await app.tap(find.text('Immediately'));
    expect(app.container.read(settingsProvider).lockAfterSeconds, 0);
    app.now = app.now.add(const Duration(minutes: 1));
    app.system.answer = UnlockResult.cancelled;
    for (final state in const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await app.settle();
    expect(find.text('Vaelo is locked'), findsOneWidget);
    await app.stop();
  });

  testWidgets('setting the clock back does not keep the lock open', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.appLock, true)
          .having(Setting.lockAfterSeconds, 300),
    );
    void leaveAndReturn(Duration away, {required Duration byTheClock}) {
      for (final state in const [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      app
        ..sinceBoot += away
        ..now = app.now.add(byTheClock);
      for (final state in const [
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
    }

    app
      ..now = app.now.add(const Duration(minutes: 1))
      ..system.answer = UnlockResult.cancelled;
    const minute = Duration(minutes: 1);
    leaveAndReturn(minute, byTheClock: minute);
    await app.settle();
    expect(find.text('Vaelo is locked'), findsNothing);
    leaveAndReturn(minute * 30, byTheClock: minute);
    await app.settle();
    expect(find.text('Vaelo is locked'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a new phone can begin with a backup', (tester) async {
    final app = await AppHarness.start(tester, now: _now, settings: AppSettings());
    await app.tap(find.text('Get started'));
    await app.tap(find.text('Continue'));
    app.files.next = utf8.encode('not a backup');
    await app.tap(find.text('I have a backup'));
    expect(find.text('This file is not a Vaelo backup.'), findsOneWidget);
    expect(app.container.read(settingsProvider).onboarded, isFalse);

    app.files.next = File('test/fixtures/backup_v2.json').readAsBytesSync();
    await app.tap(find.text('I have a backup'));
    await app.settle();
    final settings = app.container.read(settingsProvider);
    expect((settings.onboarded, settings.displayName), (true, 'Ada'));
    expect(app.container.read(tasksProvider).value!.length, greaterThan(50));
    expect(find.text('I have a backup'), findsNothing);
    await app.go('/settings/data');
    expect(find.text('Undo the last restore'), findsNothing, reason: 'nothing was replaced');
    await app.stop();
  });
}
