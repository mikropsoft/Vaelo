import 'package:flutter/widgets.dart';

import '../domain/failures.dart';
import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../utils/error_log.dart';
import 'overlays.dart';

String backupProblemText(AppLocalizations l10n, BackupProblem problem) => switch (problem) {
  BackupProblem.notJson || BackupProblem.notVaelo => l10n.dataErrorNotJson,
  BackupProblem.newerVersion => l10n.dataErrorNewer,
  BackupProblem.corrupted => l10n.dataErrorCorrupted,
  BackupProblem.tooLarge => l10n.dataErrorTooLarge,
  BackupProblem.wrongPassword => l10n.dataErrorPassword,
};

/// Runs [action]. Returns what to tell the user if it fails, which is
/// [fallback] for errors that nobody has thought of.
Future<String?> attempt(
  AppLocalizations l10n,
  String fallback,
  Future<void> Function() action,
) async {
  try {
    await action();
    return null;
  } on BackupFailure catch (failure, stack) {
    if (failure.problem != BackupProblem.wrongPassword) errorLog.add(failure, stack);
    return backupProblemText(l10n, failure.problem);
  } on Object catch (error, stack) {
    errorLog.add(error, stack);
    return fallback;
  }
}

/// The same, telling it right away.
Future<void> guarded(
  BuildContext context,
  String fallback,
  Future<void> Function() action,
) async {
  final problem = await attempt(context.l10n, fallback, action);
  if (problem != null && context.mounted) Toasts.show(context, problem, icon: VIcon.alert);
}
