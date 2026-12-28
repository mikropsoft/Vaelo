import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/backup_service.dart';
import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/failures.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import 'password_sheet.dart';

String backupProblemText(AppLocalizations l10n, BackupProblem problem) => switch (problem) {
  BackupProblem.notJson || BackupProblem.notVaelo => l10n.dataErrorNotJson,
  BackupProblem.newerVersion => l10n.dataErrorNewer,
  BackupProblem.corrupted => l10n.dataErrorCorrupted,
  BackupProblem.wrongPassword => l10n.dataErrorPassword,
};

/// Lets the user choose a backup and opens it, asking for its password if it
/// has one. Null after backing out.
Future<BackupContent?> openBackup(BuildContext context, WidgetRef ref) async {
  final folder = ref.read(scratchFolderProvider);
  final bytes = await ref.read(fileStoreProvider).open();
  if (bytes == null || !context.mounted) return null;
  if (!SealedBackup.isSealed(bytes)) return BackupService.readFile(bytes);
  final password = await askPassword(context);
  if (password == null) return null;
  return BackupService.read(await SealedBackup.open(bytes, password, await folder()));
}
