/// Errors the interface knows how to explain to the user.
sealed class VaeloFailure implements Exception {
  const VaeloFailure();
}

class VaultLockedFailure extends VaeloFailure {
  const VaultLockedFailure(this.cause);
  final Object cause;

  @override
  String toString() => 'VaultLockedFailure: $cause';
}

enum BackupProblem { notJson, notVaelo, newerVersion, corrupted, wrongPassword }

/// What should come back from the trash has been replaced by something new.
class RestoreConflict extends VaeloFailure {
  const RestoreConflict();
}

class BackupFailure extends VaeloFailure {
  const BackupFailure(this.problem, [this.detail]);
  final BackupProblem problem;
  final String? detail;

  @override
  String toString() => 'BackupFailure: ${problem.name} ${detail ?? ''}';
}
