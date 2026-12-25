import 'dart:io';

import 'package:drift/drift.dart' show DriftWrappedException;
import 'package:drift/isolate.dart' show DriftRemoteException;
import 'package:sqlite3/common.dart' show SqliteException;

import '../domain/failures.dart';

/// Why the database does not open.
enum VaultTrouble {
  /// Its key is missing or cannot be read. Nobody can open it any more.
  key,

  /// The phone has no space left.
  full,

  /// It could not be brought to the current version.
  upgrade,
  other;

  factory VaultTrouble.of(Object? error) => switch (error) {
    VaultLockedFailure() => key,
    SqliteException(resultCode: 13) => full,
    FileSystemException(osError: OSError(errorCode: 28)) => full,
    UpgradeFailure(:final cause) => VaultTrouble.of(cause) == full ? full : upgrade,
    DriftRemoteException(:final remoteCause) => VaultTrouble.of(remoteCause),
    DriftWrappedException(:final cause) => VaultTrouble.of(cause),
    _ => other,
  };
}
