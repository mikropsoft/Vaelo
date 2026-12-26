import 'dart:io';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;

import '../domain/failures.dart';

/// Where keys and passwords are kept, backed by the Android Keystore.
///
/// What cannot be read today may be readable after a restart of the phone, so
/// nothing in here is ever reset by itself. When a storage does not answer any
/// more and the user starts over, the new keys go into another [room], which
/// leaves the old ones as they are.
FlutterSecureStorage secretStorage([String? room]) =>
    FlutterSecureStorage(aOptions: AndroidOptions(resetOnError: false, storageNamespace: room));

/// Next to a database lies the name of the room with its key, unless that is
/// the first one.
const roomSuffix = '-room';

final _roomPattern = RegExp(r'^vaelo_keys_\d+$');

String? roomOf(Directory folder, String database) {
  final file = File(p.join(folder.path, '$database$roomSuffix'));
  if (!file.existsSync()) return null;
  final name = file.readAsStringSync().trim();
  return _roomPattern.hasMatch(name) ? name : null;
}

/// Keeps the key of a new [database] apart from every older one.
void openNewRoom(Directory folder, String database, DateTime now) =>
    File(p.join(folder.path, '$database$roomSuffix'))
        .writeAsStringSync('vaelo_keys_${now.millisecondsSinceEpoch}', flush: true);

const _keyName = 'vaelo_vault_key';

/// Reads the key of a database, or makes one if there is no database yet.
Future<String> loadVaultKey(String? room, {required bool databaseExists}) async {
  final storage = secretStorage(room);
  try {
    final stored = await storage.read(key: _keyName);
    if (stored != null) return stored;
    if (databaseExists) {
      throw const VaultLockedFailure.keyGone('The key for the existing database is missing');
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

Future<void> deleteVaultKey(String? room) => secretStorage(room).delete(key: _keyName);
