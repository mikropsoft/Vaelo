import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../domain/failures.dart';

/// A backup that only opens with its password.
///
/// Inside is a small database, encrypted by the same library as Vaelo's own.
/// It slows down guessing by deriving the key from the password in many steps.
abstract final class SealedBackup {
  static const extension = 'vaelo';
  static const minPasswordLength = 8;
  static final _header = ascii.encode('VAELO-BACKUP-1\n');

  static bool isSealed(Uint8List bytes) {
    if (bytes.length < _header.length) return false;
    for (final (i, byte) in _header.indexed) {
      if (bytes[i] != byte) return false;
    }
    return true;
  }

  /// [folder] holds the encrypted file for a moment. The content itself is
  /// never written anywhere.
  static Future<Uint8List> seal(String json, String password, Directory folder) => Isolate.run(
    () => _withFile(folder, (file) {
      final db = sqlite3.open(file.path);
      try {
        _unlock(db, password);
        db
          ..execute('CREATE TABLE backup (content BLOB NOT NULL)')
          ..execute('INSERT INTO backup VALUES (?)', [gzip.encode(utf8.encode(json))]);
      } finally {
        db.close();
      }
      return (BytesBuilder(copy: false)
            ..add(_header)
            ..add(file.readAsBytesSync()))
          .takeBytes();
    }),
  );

  static Future<String> open(Uint8List bytes, String password, Directory folder) => Isolate.run(
    () => _withFile(folder, (file) {
      file.writeAsBytesSync(Uint8List.sublistView(bytes, _header.length));
      final db = sqlite3.open(file.path);
      try {
        _unlock(db, password);
        try {
          db.select('SELECT count(*) FROM sqlite_master');
        } on SqliteException {
          throw const BackupFailure(BackupProblem.wrongPassword);
        }
        final content = db.select('SELECT content FROM backup').single['content'];
        return utf8.decode(gzip.decode(content as List<int>));
      } on BackupFailure {
        rethrow;
      } on Object {
        throw const BackupFailure(BackupProblem.corrupted);
      } finally {
        db.close();
      }
    }),
  );

  static void _unlock(Database db, String password) {
    if (db.select('PRAGMA cipher').isEmpty) {
      throw StateError('The SQLite library has no encryption support');
    }
    db.execute("PRAGMA key = '${password.replaceAll("'", "''")}'");
  }

  static T _withFile<T>(Directory folder, T Function(File file) work) {
    final own = folder.createTempSync('backup');
    try {
      return work(File(p.join(own.path, 'backup.db')));
    } finally {
      own.deleteSync(recursive: true);
    }
  }
}
