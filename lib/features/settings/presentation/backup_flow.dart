import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/database/backup_service.dart';
import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/failures.dart';
import '../../../core/files/file_store.dart';
import '../../../core/l10n/l10n.dart';
import 'password_sheet.dart';

final fileStoreProvider = Provider<FileStore>((ref) => const SystemFileStore());

/// For files that only exist for a moment.
final scratchFolderProvider = Provider<Future<Directory> Function()>(
  (ref) => getTemporaryDirectory,
);

String backupProblemText(AppLocalizations l10n, BackupProblem problem) => switch (problem) {
  BackupProblem.notJson || BackupProblem.notVaelo => l10n.dataErrorNotJson,
  BackupProblem.newerVersion => l10n.dataErrorNewer,
  BackupProblem.corrupted => l10n.dataErrorCorrupted,
  BackupProblem.wrongPassword => l10n.dataErrorPassword,
};

/// Lets the user choose a backup and opens it, asking for its password if it
/// has one. Null after backing out.
Future<({String json, BackupSummary summary})?> openBackup(
  BuildContext context,
  WidgetRef ref,
) async {
  final folder = ref.read(scratchFolderProvider);
  final bytes = await ref.read(fileStoreProvider).open();
  if (bytes == null || !context.mounted) return null;
  final String json;
  if (SealedBackup.isSealed(bytes)) {
    final password = await askPassword(context);
    if (password == null) return null;
    json = await SealedBackup.open(bytes, password, await folder());
  } else {
    json = _text(bytes);
  }
  return (json: json, summary: BackupService.inspect(json));
}

String _text(Uint8List bytes) {
  try {
    return utf8.decode(bytes);
  } on FormatException {
    throw const BackupFailure(BackupProblem.notJson);
  }
}
