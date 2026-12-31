import 'trash.dart';

/// Errors the interface knows how to explain to the user.
sealed class VaeloFailure implements Exception {
  const VaeloFailure();
}

class VaultLockedFailure extends VaeloFailure {
  const VaultLockedFailure(this.cause) : keyGone = false;
  const VaultLockedFailure.keyGone(this.cause) : keyGone = true;

  final Object cause;

  /// Whether there is no key at all, as opposed to one that cannot be read at
  /// the moment.
  final bool keyGone;

  @override
  String toString() => 'VaultLockedFailure: $cause';
}

/// The database is from an older version and could not be brought to this one.
class UpgradeFailure extends VaeloFailure {
  const UpgradeFailure(this.cause);
  final Object cause;

  @override
  String toString() => 'UpgradeFailure: $cause';
}

enum BackupProblem { notJson, notVaelo, newerVersion, corrupted, tooLarge, wrongPassword }

/// What should come back from the trash has been replaced by something new.
class RestoreConflict extends VaeloFailure {
  const RestoreConflict(this.kind);
  final TrashKind kind;
}

class BackupFailure extends VaeloFailure {
  const BackupFailure(this.problem, [this.detail]);
  final BackupProblem problem;
  final String? detail;

  @override
  String toString() => 'BackupFailure: ${problem.name} ${detail ?? ''}';
}
