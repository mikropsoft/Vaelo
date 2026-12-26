import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../domain/failures.dart';
import 'key_store.dart';

const vaultFileName = 'vaelo.db';

/// Opens the encrypted database.
///
/// The random key is created on first launch and kept in the Android Keystore
/// backed secure storage. If a database exists but its key cannot be read, the
/// file is left untouched and a [VaultLockedFailure] is reported.
QueryExecutor openVault([
  Future<Directory> Function() folder = getApplicationSupportDirectory,
  String name = vaultFileName,
]) => LazyDatabase(() async {
  final place = await folder();
  final file = File(p.join(place.path, name));
  final key = await loadVaultKey(roomOf(place, name), databaseExists: file.existsSync());
  return NativeDatabase.createInBackground(file, setup: _setup(key));
});

/// The database lives in an isolate of its own. This takes only the key there.
void Function(Database db) _setup(String key) =>
    (db) => configureVault(db, key);

/// A place to try things out that disappears when it is closed.
QueryExecutor openInMemory() => NativeDatabase.memory();

void configureVault(Database db, String key) {
  final cipher = db.select('PRAGMA cipher');
  if (cipher.isEmpty) {
    throw const VaultLockedFailure('The SQLite library has no encryption support');
  }
  // A button on a reminder may write while the app opens or reads.
  db.execute('PRAGMA busy_timeout = 5000');
  db.execute("PRAGMA key = '$key'");
  db.select('SELECT count(*) FROM sqlite_master');
  db.execute('PRAGMA journal_mode = WAL');
}

/// SQLite keeps some of a database in files next to it, and Vaelo the room of
/// its key.
const vaultSuffixes = ['', '-wal', '-shm', '-journal', roomSuffix];

/// Deletes a database whose key is gone, and what is left of the key.
Future<void> deleteVault(Directory folder) async {
  final room = roomOf(folder, vaultFileName);
  for (final suffix in vaultSuffixes) {
    final file = File(p.join(folder.path, '$vaultFileName$suffix'));
    if (file.existsSync()) await file.delete();
  }
  await deleteVaultKey(room);
}
