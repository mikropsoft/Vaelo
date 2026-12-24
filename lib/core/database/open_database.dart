import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../domain/failures.dart';

const _keyName = 'vaelo_vault_key';
const _fileName = 'vaelo.db';

/// Opens the encrypted database.
///
/// The random key is created on first launch and kept in the Android Keystore
/// backed secure storage. If a database exists but its key cannot be read, the
/// file is left untouched and a [VaultLockedFailure] is reported.
QueryExecutor openVault() => LazyDatabase(() async {
  final directory = await getApplicationSupportDirectory();
  final file = File(p.join(directory.path, _fileName));
  final key = await _loadKey(databaseExists: file.existsSync());
  return NativeDatabase.createInBackground(file, setup: (db) => configureVault(db, key));
});

/// A place to try things out that disappears when it is closed.
QueryExecutor openInMemory() => NativeDatabase.memory();

void configureVault(Database db, String key) {
  final cipher = db.select('PRAGMA cipher');
  if (cipher.isEmpty) {
    throw const VaultLockedFailure('The SQLite library has no encryption support');
  }
  db.execute("PRAGMA key = '$key'");
  db.select('SELECT count(*) FROM sqlite_master');
  db.execute('PRAGMA journal_mode = WAL');
  // A button on a reminder may write while the app is reading.
  db.execute('PRAGMA busy_timeout = 5000');
}

/// Deletes a database that cannot be opened any more, together with its key.
Future<void> deleteVault() async {
  final directory = await getApplicationSupportDirectory();
  for (final suffix in ['', '-wal', '-shm', '-journal']) {
    final file = File(p.join(directory.path, '$_fileName$suffix'));
    if (file.existsSync()) await file.delete();
  }
  // Clears the storage if the key in it is what cannot be read.
  const storage = FlutterSecureStorage(aOptions: AndroidOptions(resetOnError: true));
  await storage.delete(key: _keyName);
}

Future<String> _loadKey({required bool databaseExists}) async {
  const storage = FlutterSecureStorage(aOptions: AndroidOptions(resetOnError: false));
  try {
    final stored = await storage.read(key: _keyName);
    if (stored != null) return stored;
    if (databaseExists) {
      throw const VaultLockedFailure('The key for the existing database is missing');
    }
    final random = Random.secure();
    final key = [
      for (var i = 0; i < 32; i++) random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
    await storage.write(key: _keyName, value: key);
    return key;
  } on VaultLockedFailure {
    rethrow;
  } on Object catch (error) {
    throw VaultLockedFailure(error);
  }
}
