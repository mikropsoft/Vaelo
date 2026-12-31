import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:vaelo/core/database/sealed_backup.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/photo.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/utils/packing.dart';
import 'package:vaelo/features/achievements/domain/experience.dart';
import 'package:vaelo/features/finance/domain/account.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/focus/domain/focus.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  Future<int> water(TestVault v, {int target = 8, bool minutes = false}) => v.habits.save(
    HabitDraft(
      name: 'Water',
      hue: Hue.tide,
      icon: 'drop',
      targetCount: target,
      focusMinutes: minutes,
      startDay: v.today,
    ),
  );

  test('taps in quick succession all count', () async {
    final v = TestVault();
    final id = await water(v);
    await Future.wait([for (var i = 0; i < 10; i++) v.habits.addCount(id, v.today, 1)]);
    expect((await v.habits.watchLogs().first).single.count, 10);
    expect(await v.xp(XpSource.habit), hasLength(1));

    expect(await v.habits.addCount(id, v.today, -3), 7);
    expect(await v.xp(XpSource.habit), isEmpty, reason: 'the goal of 8 is missed again');
    expect(await v.habits.addCount(id, v.today, -20), 0);
    expect(await v.habits.watchLogs().first, isEmpty);
    expect(await v.habits.addCount(id, v.today.addDays(1), 1), 0, reason: 'not yet');
  });

  group('focused time and habits', () {
    Future<void> focus(TestVault v, int habit, {required int minutes}) async {
      await v.focus.saveActive(
        ActiveFocus(
          phase: FocusPhase.focus,
          round: 1,
          plannedSeconds: 25 * 60,
          startedAt: v.now,
          accumulatedMs: 0,
          resumedAt: v.now,
          taskId: null,
          habitId: habit,
        ),
      );
      v.now = v.now.add(Duration(minutes: minutes));
      await v.focus.finishActive(v.now);
    }

    test('a finished session counts once', () async {
      final v = TestVault();
      final id = await water(v, target: 2);
      await focus(v, id, minutes: 25);
      await focus(v, id, minutes: 10);
      expect((await v.habits.watchLogs().first).single.count, 1, reason: 'one ended early');
      expect((await v.focus.watchSessions().first).map((s) => s.habitId), [id, id]);
    });

    test('or counts its minutes', () async {
      final v = TestVault();
      final id = await water(v, target: 30, minutes: true);
      await focus(v, id, minutes: 25);
      expect(await v.xp(XpSource.habit), isEmpty);
      await focus(v, id, minutes: 10);
      expect((await v.habits.watchLogs().first).single.count, 35);
      expect(await v.xp(XpSource.habit), hasLength(1));
    });

    test('a deleted habit is no reason to lose the session', () async {
      final v = TestVault();
      final id = await water(v);
      await v.habits.delete(id);
      await focus(v, id, minutes: 25);
      expect((await v.focus.watchSessions().first).single.habitId, isNull);
      expect(await v.habits.watchLogs().first, isEmpty);
    });
  });

  test('further reminders stay with a task and its next occurrence', () async {
    final v = TestVault();
    final id = await v.tasks.save(
      TaskDraft(
        title: 'Flight',
        dueDay: v.today,
        reminderOffset: 60,
        extraReminders: const [1440, 60, 0],
        recurrence: const Recurrence(unit: RecurrenceUnit.daily),
      ),
    );
    await v.tasks.setDone(id, done: true);
    final tasks = await v.tasks.watchAll().first;
    expect(tasks, hasLength(2));
    expect(tasks.map((t) => t.task.reminders.join(',')).toSet(), {'60,1440,0'});
    await v.tasks.save(TaskDraft(id: id, title: 'Flight', extraReminders: const [30]));
    final undated = (await v.tasks.watchAll().first).firstWhere((t) => t.id == id).task;
    expect(undated.reminders, isEmpty, reason: 'nothing to remind of without a date');
  });

  test('words written in a note that is gone are kept in a new one', () async {
    final v = TestVault();
    const draft = NoteDraft(
      kind: NoteKind.checklist,
      title: 'Trip',
      checks: [NoteCheckDraft(content: 'Tent')],
      tags: ['summer'],
    );
    final first = await v.notes.save(draft);
    await v.notes.delete(first);
    final second = await v.notes.save(draft.withId(first));
    expect(second, isNot(first));
    final note = (await v.notes.watchAll().first).single;
    expect((note.id, note.note.title, note.checks.single.content), (second, 'Trip', 'Tent'));
    expect(note.tags.single.name, 'summer');
    expect(
      await v.trash.watchAll().first,
      hasLength(1),
      reason: 'the old one can still return',
    );
  });

  test('a note goes to the trash by what it begins with', () async {
    final v = TestVault();
    final id = await v.notes.save(
      const NoteDraft(
        kind: NoteKind.checklist,
        checks: [
          NoteCheckDraft(content: 'Milk'),
          NoteCheckDraft(content: 'Bread'),
        ],
      ),
    );
    await v.notes.delete(id);
    expect((await v.trash.watchAll().first).single.title, 'Milk');
    expect(await v.notes.delete(id), isNull);
  });

  group('pictures in notes', () {
    final picture = Uint8List.fromList([for (var i = 0; i < 5000; i++) i * 7 % 256]);
    PhotoDraft photo() => PhotoDraft(content: picture, width: 40, height: 30);

    test('come back from the trash and from a backup exactly as they were', () async {
      final v = TestVault();
      final id = await v.notes.save(const NoteDraft(kind: NoteKind.text));
      await v.notes.addPhoto(id, photo());
      final second = await v.notes.addPhoto(id, photo());
      expect(second.sortOrder, 1);
      final note = (await v.notes.watchAll().first).single;
      expect(note.isBlank, isFalse, reason: 'a picture is something');
      expect(note.photos.map((p) => (p.width, p.height)), [(40, 30), (40, 30)]);

      final place = await v.notes.delete(id);
      expect(await v.notes.photo(second.id), isNull);
      await v.trash.restore(place!);
      expect(await v.notes.photo(second.id), picture);

      final copy = await v.backup.exportText();
      final other = TestVault();
      await other.backup.restoreText(copy);
      expect(await other.notes.photo(second.id), picture);
      expect(copy, contains(base64Encode(picture)));
    });

    test('can be taken out and put back', () async {
      final v = TestVault();
      final id = await v.notes.save(const NoteDraft(kind: NoteKind.text, title: 'Trip'));
      final added = await v.notes.addPhoto(id, photo());
      final removed = await v.notes.removePhoto(added.id);
      expect((await v.notes.watchAll().first).single.photos, isEmpty);
      final back = await v.notes.addPhoto(id, removed!);
      expect(await v.notes.photo(back.id), picture);
      expect(await v.notes.removePhoto(999), isNull);
    });

    test('a backup with a broken one is refused', () async {
      final v = TestVault();
      final id = await v.notes.save(const NoteDraft(kind: NoteKind.text, title: 'Trip'));
      await v.notes.addPhoto(id, photo());
      final copy = (await v.backup.exportText()).replaceFirst('"width":40', '"width":0');
      await expectLater(v.backup.restoreText(copy), throwsA(isA<BackupFailure>()));
      expect((await v.notes.watchAll().first).single.photos.single.width, 40);
    });
  });

  group('accounts', () {
    Future<(int, int)> two(TestVault v) async => (
      await v.finance.saveAccount(
        const AccountDraft(name: 'Bank', hue: Hue.sky, icon: 'wallet', openingBalance: 100000),
      ),
      await v.finance.saveAccount(
        const AccountDraft(name: 'Cash', hue: Hue.leaf, icon: 'wallet', openingBalance: 5000),
      ),
    );

    Future<AccountBalances> balances(TestVault v) async => AccountBalances(
      accounts: await v.finance.watchAccounts().first,
      entries: await v.finance.watchEntries().first,
      transfers: await v.finance.watchTransfers().first,
      today: v.today,
    );

    LedgerDraft spend(TestVault v, int amount, int? account, {int days = 0}) => LedgerDraft(
      kind: EntryKind.expense,
      amount: amount,
      day: v.today.addDays(days),
      accountId: account,
    );

    test('know what lies on them', () async {
      final v = TestVault();
      final (bank, cash) = await two(v);
      await v.finance.saveEntry(spend(v, 20000, bank));
      await v.finance.saveEntry(spend(v, 700, null));
      await v.finance.saveEntry(spend(v, 9000, bank, days: 1));
      await v.finance.saveTransfer(
        TransferDraft(fromId: bank, toId: cash, amount: 30000, day: v.today),
      );
      final now = await balances(v);
      expect((now.of(bank), now.of(cash), now.total), (50000, 35000, 85000));
      expect(
        () => v.finance.saveTransfer(
          TransferDraft(fromId: bank, toId: bank, amount: 1, day: v.today),
        ),
        throwsArgumentError,
      );
      expect(usualAccount(await v.finance.watchAccounts().first, const []), bank);
      await v.finance.saveEntry(spend(v, 100, cash));
      expect(
        usualAccount(
          await v.finance.watchAccounts().first,
          await v.finance.watchEntries().first,
        ),
        cash,
      );
    });

    test('leave their entries and the other side alone when they go', () async {
      final v = TestVault();
      final (bank, cash) = await two(v);
      final entry = await v.finance.saveEntry(spend(v, 20000, bank));
      await v.finance.saveTransfer(
        TransferDraft(fromId: bank, toId: cash, amount: 30000, day: v.today),
      );
      final place = await v.finance.deleteAccount(bank);
      expect((await v.finance.watchEntries().first).single.accountId, isNull);
      expect((await balances(v)).of(cash), 35000);
      await v.trash.restore(place!);
      final back = (await v.finance.watchEntries().first).single;
      expect((back.id, back.accountId), (entry, bank));
      expect((await balances(v)).of(bank), 50000);
      final transfer = (await v.finance.watchTransfers().first).single;
      expect((transfer.fromId, transfer.toId), (bank, cash));

      final gone = await v.finance.deleteTransfer(transfer.id);
      expect((await balances(v)).of(cash), 5000);
      await v.trash.restore(gone!);
      expect((await balances(v)).of(cash), 35000);
    });

    test('follow what repeats, and keep their order', () async {
      final v = TestVault();
      final (bank, cash) = await two(v);
      await v.finance.saveSubscription(
        SubscriptionDraft(
          name: 'Music',
          amount: 9990,
          cycle: BillingCycle.monthly,
          hue: Hue.iris,
          startDay: v.today,
          accountId: cash,
        ),
      );
      expect((await v.finance.watchEntries().first).single.accountId, cash);
      await v.finance.reorderAccounts([cash, bank]);
      expect((await v.finance.watchAccounts().first).map((a) => a.id), [cash, bank]);
    });

    test('many entries can come and go at once', () async {
      final v = TestVault();
      final ids = await v.finance.saveEntries([
        for (var i = 1; i <= 40; i++) spend(v, i, null, days: -i),
      ]);
      expect(ids.toSet(), hasLength(40));
      await v.finance.removeEntries(ids);
      expect(await v.finance.watchEntries().first, isEmpty);
    });
  });

  group('backups with a password', () {
    late Directory folder;
    setUp(() => folder = Directory.systemTemp.createTempSync('vaelo_sealed'));
    tearDown(() => folder.deleteSync(recursive: true));

    test('take many steps to guess', () async {
      final sealed = await SealedBackup.seal(packText('{"a":1}'), "o'clock 12", folder);
      expect(ascii.decode(sealed.sublist(0, 15)), 'VAELO-BACKUP-2\n');
      expect(utf8.decode(await SealedBackup.open(sealed, "o'clock 12", folder)), '{"a":1}');
      await expectLater(
        SealedBackup.open(sealed, 'o clock 12', folder),
        throwsA(
          isA<BackupFailure>().having((f) => f.problem, 'problem', BackupProblem.wrongPassword),
        ),
      );
      // The number of steps is part of it: with the old one it stays shut.
      final file = File('${folder.path}/old.db')..writeAsBytesSync(sealed.sublist(15));
      final db = sqlite3.open(file.path)..execute("PRAGMA key = 'o''clock 12'");
      expect(() => db.select('SELECT * FROM backup'), throwsA(isA<SqliteException>()));
      db.close();
    });

    test('of older versions still open', () async {
      final file = File('${folder.path}/old.db');
      sqlite3.open(file.path)
        ..execute("PRAGMA key = 'long enough'")
        ..execute('CREATE TABLE backup (content BLOB NOT NULL)')
        ..execute('INSERT INTO backup VALUES (?)', [gzip.encode(utf8.encode('{"old":true}'))])
        ..close();
      final sealed = Uint8List.fromList([
        ...ascii.encode('VAELO-BACKUP-1\n'),
        ...file.readAsBytesSync(),
      ]);
      expect(SealedBackup.isSealed(sealed), isTrue);
      expect(
        utf8.decode(await SealedBackup.open(sealed, 'long enough', folder)),
        '{"old":true}',
      );
      expect(SealedBackup.isSealed(ascii.encode('VAELO-BACKUP-3\nmore')), isFalse);
    });
  });
}
