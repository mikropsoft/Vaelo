import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../domain/failures.dart';
import '../utils/packing.dart';

/// A backup that only opens with its password.
///
/// Inside is a small database, encrypted by the same library as Vaelo's own.
/// It slows down guessing by deriving the key from the password in many steps,
/// and the first line of the file tells how many.
abstract final class SealedBackup {
  static const extension = 'vaelo';
  static const minPasswordLength = 8;

  /// The first lines there have been, all of the same length. Files written
  /// before 1.4.0 took the number of steps the library comes with.
  static final _stepsByHeader = {ascii.encode('VAELO-BACKUP-1\n'): 64007, _header: _steps};
  static final _header = ascii.encode('VAELO-BACKUP-2\n');
  static const _steps = 600000;

  static bool isSealed(Uint8List bytes) => _stepsOf(bytes) != null;

  static int? _stepsOf(Uint8List bytes) {
    if (bytes.length < _header.length) return null;
    final start = ascii.decode(bytes.sublist(0, _header.length), allowInvalid: true);
    for (final MapEntry(key: header, value: steps) in _stepsByHeader.entries) {
      if (ascii.decode(header) == start) return steps;
    }
    return null;
  }

  /// Seals text that is [packed] already. [folder] holds the encrypted file for
  /// a moment. The content itself is never written anywhere.
  static Future<Uint8List> seal(Uint8List packed, String password, Directory folder) =>
      Isolate.run(
        () => _withFile(folder, (file) {
          final db = sqlite3.open(file.path);
          try {
            _unlock(db, password, _steps);
            db
              ..execute('CREATE TABLE backup (content BLOB NOT NULL)')
              ..execute('INSERT INTO backup VALUES (?)', [packed]);
          } finally {
            db.close();
          }
          return (BytesBuilder(copy: false)
                ..add(_header)
                ..add(file.readAsBytesSync()))
              .takeBytes();
        }),
      );

  /// Returns the text as it was before it was packed.
  static Future<Uint8List> open(Uint8List bytes, String password, Directory folder) =>
      Isolate.run(
        () => _withFile(folder, (file) {
          file.writeAsBytesSync(Uint8List.sublistView(bytes, _header.length));
          final db = sqlite3.open(file.path);
          try {
            _unlock(db, password, _stepsOf(bytes)!);
            try {
              db.select('SELECT count(*) FROM sqlite_master');
            } on SqliteException {
              throw const BackupFailure(BackupProblem.wrongPassword);
            }
            final content = db.select('SELECT content FROM backup').single['content'];
            return unpack(content as Uint8List);
          } on BackupFailure {
            rethrow;
          } on Object {
            throw const BackupFailure(BackupProblem.corrupted);
          } finally {
            db.close();
          }
        }),
      );

  static void _unlock(Database db, String password, int steps) {
    if (db.select('PRAGMA cipher').isEmpty) {
      throw StateError('The SQLite library has no encryption support');
    }
    db.execute('PRAGMA kdf_iter = $steps');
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
