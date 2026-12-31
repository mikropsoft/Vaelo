import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:vaelo/app/vault_rescue.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/database/aside_vaults.dart';
import 'package:vaelo/core/database/backup_service.dart';
import 'package:vaelo/core/database/vault_trouble.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

/// The encrypted database as a real file, when it does not open any more.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory folder;
  late DateTime now;
  late ProviderContainer app;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    folder = Directory.systemTemp.createTempSync('vaelo_aside');
    now = DateTime(2026, 3, 9, 10);
    app = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        clockProvider.overrideWithValue(() => now),
        appFolderProvider.overrideWithValue(() async => folder),
        scratchFolderProvider.overrideWithValue(() async => folder),
      ],
    );
  });
  tearDown(() async {
    await app.read(databaseProvider).close();
    app.dispose();
    folder.deleteSync(recursive: true);
  });

  Future<List<String>> titles() async => [
    for (final item in await app.read(taskRepositoryProvider).watchAll().first) item.task.title,
  ];
  Future<void> save(String title) =>
      app.read(taskRepositoryProvider).save(TaskDraft(title: title));

  test('data that was put aside can be opened again with the same key', () async {
    await save('Old');
    await app.read(replaceVaultProvider)(null, keepOld: true);
    expect(await titles(), isEmpty);
    await save('New');

    final asides = app.read(asideVaultsProvider);
    final since = (await asides.all()).single;
    expect(since, now);
    final old = asides.open(since);
    await old.ensureOpen(app.read(databaseProvider));
    final rows = await old.runSelect('SELECT title FROM tasks', const []);
    expect(rows.single['title'], 'Old');
    await old.close();
    expect(await titles(), ['New']);

    now = now.add(const Duration(days: AsideVaults.keepDays - 1));
    await asides.dropOld();
    expect(await asides.all(), hasLength(1));
    now = now.add(const Duration(days: 2));
    await asides.dropOld();
    expect(await asides.all(), isEmpty);
    expect(
      folder.listSync().where((file) => file.path.contains('vaelo-aside')),
      isEmpty,
      reason: 'nothing of it stays behind',
    );
    expect(await titles(), ['New']);
  });

  test('without its key the old data is of no use to anyone and goes', () async {
    await save('Old');
    await app.read(databaseProvider).close();
    FlutterSecureStorage.setMockInitialValues({});
    app.invalidate(databaseProvider);
    Object? error;
    try {
      await app.read(settingsRepositoryProvider).load();
    } on Object catch (e) {
      error = e;
    }
    expect(VaultTrouble.of(error), VaultTrouble.keyGone);
    await app.read(replaceVaultProvider)(null, keepOld: false);
    expect(await titles(), isEmpty);
    expect(await app.read(asideVaultsProvider).all(), isEmpty);
  });

  test('a backup that does not fit leaves the old data where it is', () async {
    await save('Old');
    final lost = await readText(
      jsonEncode({
        'app': 'vaelo',
        'format': BackupService.formatVersion,
        'schema': AppDatabase.currentSchema,
        'createdAt': '2026-03-09T10:00:00Z',
        'tables': {
          'subtasks': [
            {'id': 1, 'task_id': 777, 'title': 'lost', 'done': 0, 'sort_order': 0},
          ],
        },
      }),
    );
    await expectLater(
      app.read(replaceVaultProvider)(lost, keepOld: true),
      throwsA(isA<BackupFailure>()),
    );
    expect(await app.read(asideVaultsProvider).all(), isEmpty);
    expect(await titles(), ['Old']);
  });

  test('the reason is found through everything that is wrapped around it', () {
    final full = SqliteException(extendedResultCode: 13, message: 'full');
    final broken = SqliteException(extendedResultCode: 11, message: 'malformed');
    expect(VaultTrouble.of(full), VaultTrouble.full);
    expect(VaultTrouble.of(UpgradeFailure(full)), VaultTrouble.full);
    expect(VaultTrouble.of(UpgradeFailure(broken)), VaultTrouble.upgrade);
    expect(VaultTrouble.of(broken), VaultTrouble.other);
    expect(
      VaultTrouble.of(const FileSystemException('', '', OSError('no space', 28))),
      VaultTrouble.full,
    );
    expect(VaultTrouble.of(const VaultLockedFailure('later')), VaultTrouble.keyLocked);
    expect(VaultTrouble.of(const VaultLockedFailure.keyGone('gone')), VaultTrouble.keyGone);
    expect(VaultTrouble.of(null), VaultTrouble.other);
  });
}
