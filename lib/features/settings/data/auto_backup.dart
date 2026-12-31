import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;

import '../../../core/database/key_store.dart';
import '../../../core/database/open_database.dart';
import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/day.dart';
import '../../../core/files/folder_store.dart';
import '../../../core/providers/providers.dart';
import '../../../core/utils/error_log.dart';
import '../domain/app_settings.dart';
import '../domain/backup_history.dart';

/// Where the automatic backup goes and how it went the last time.
class AutoBackupState {
  const AutoBackupState({
    required this.folder,
    required this.name,
    required this.sealed,
    this.lastDay,
    this.failedDay,
    this.toldDay,
    this.mark,
    this.lost = false,
  });

  /// It was on, but nobody knows any more where the copies went.
  const AutoBackupState.lost() : this(folder: '', name: '', sealed: false, lost: true);

  factory AutoBackupState.fromJson(Map<String, dynamic> json) => AutoBackupState(
    folder: json['folder'] as String,
    name: json['name'] as String,
    sealed: json['sealed'] as bool,
    lastDay: Day.tryParse(json['lastDay'] as String? ?? ''),
    failedDay: Day.tryParse(json['failedDay'] as String? ?? ''),
    toldDay: Day.tryParse(json['toldDay'] as String? ?? ''),
    mark: json['mark'] as String?,
    lost: json['lost'] == true,
  );

  final String folder;
  final String name;

  /// Whether the copies have a password.
  final bool sealed;
  final Day? lastDay;

  /// Set while the last try has failed.
  final Day? failedDay;

  /// When the user has last been told about that.
  final Day? toldDay;

  /// Tells whether anything is different from the last copy.
  final String? mark;

  /// Whether the folder or the password got lost, so that only the user can get
  /// it going again.
  final bool lost;

  AutoBackupState after({
    Day? saved,
    Day? failed,
    Day? told,
    String? mark,
    bool lost = false,
  }) => AutoBackupState(
    folder: folder,
    name: name,
    sealed: sealed,
    lastDay: saved ?? lastDay,
    failedDay: failed,
    toldDay: told ?? toldDay,
    mark: mark ?? this.mark,
    lost: lost,
  );

  Map<String, Object?> toJson() => {
    'folder': folder,
    'name': name,
    'sealed': sealed,
    'lastDay': ?lastDay?.iso,
    'failedDay': ?failedDay?.iso,
    'toldDay': ?toldDay?.iso,
    'mark': ?mark,
    if (lost) 'lost': true,
  };
}

enum AutoBackupResult { saved, notNeeded, failed }

/// Saves a copy of everything once a day into a folder of the user's choice.
///
/// Folder and password belong to this phone. They are kept outside of the
/// database, so that they are not part of any backup.
class AutoBackup extends AsyncNotifier<AutoBackupState?> {
  static const fileName = 'auto_backup.json';
  static const _passwordKey = 'vaelo_auto_backup_password';

  bool _running = false;

  @override
  Future<AutoBackupState?> build() async {
    final file = await _file();
    if (!file.existsSync()) return null;
    try {
      return AutoBackupState.fromJson(
        jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
      );
    } on Object {
      return const AutoBackupState.lost();
    }
  }

  Future<File> _file() async =>
      File(p.join((await ref.read(appFolderProvider)()).path, fileName));

  /// The password lies where the key of the database is.
  Future<FlutterSecureStorage> _secrets() async =>
      secretStorage(roomOf(await ref.read(appFolderProvider)(), vaultFileName));

  Future<void> _store(AutoBackupState? next) async {
    final file = await _file();
    if (next != null) {
      // Half a file would look as if the backup had never been turned on.
      (File(
        '${file.path}.new',
      )..writeAsStringSync(jsonEncode(next.toJson()), flush: true)).renameSync(file.path);
    } else if (file.existsSync()) {
      file.deleteSync();
    }
    state = AsyncData(next);
  }

  /// Saves the first copy into [picked] and goes on with it every day. An empty
  /// [password] stands for none. Nothing changes if the folder does not work.
  Future<bool> turnOn(PickedFolder picked, String password) async {
    final before = await future;
    final today = Day.of(ref.read(clockProvider)());
    var next = AutoBackupState(
      folder: picked.folder,
      name: picked.name,
      sealed: password.isNotEmpty,
      lastDay: today,
    );
    try {
      next = next.after(mark: await _save(next, today, password, force: true));
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'saving the first copy');
      if (picked.folder != before?.folder) await _release(picked.folder);
      return false;
    }
    final secrets = await _secrets();
    if (next.sealed) {
      await secrets.write(key: _passwordKey, value: password);
    } else {
      await secrets.delete(key: _passwordKey);
    }
    await _store(next);
    if (before != null && before.folder != next.folder) await _release(before.folder);
    await _noteBackup(today);
    return true;
  }

  /// The copies saved so far stay where they are.
  Future<void> turnOff() async {
    final before = await future;
    if (before == null) return;
    await _store(null);
    await _release(before.folder);
    try {
      await (await _secrets()).delete(key: _passwordKey);
    } on Object {
      // Nothing uses it any more.
    }
  }

  Future<void> _release(String folder) async {
    if (folder.isEmpty) return;
    try {
      await ref.read(folderStoreProvider).release(folder);
    } on Object {
      // The folder may be gone together with the access to it.
    }
  }

  /// Saves today's copy if there is none yet, or in any case with [force].
  Future<AutoBackupResult> run({bool force = false}) async {
    final before = await future;
    final today = Day.of(ref.read(clockProvider)());
    if (before == null || _running || !force && before.lastDay == today) {
      return AutoBackupResult.notNeeded;
    }
    if (before.lost) {
      await _store(before.after(failed: today, lost: true));
      return AutoBackupResult.failed;
    }
    _running = true;
    try {
      final password = before.sealed ? await (await _secrets()).read(key: _passwordKey) : '';
      if (password == null) {
        await _store(before.after(failed: today, lost: true));
        return AutoBackupResult.failed;
      }
      final mark = await _save(before, today, password, force: force);
      await _store(before.after(saved: today, mark: mark));
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'saving the automatic backup');
      await _store(before.after(failed: today));
      return AutoBackupResult.failed;
    } finally {
      _running = false;
    }
    await _noteBackup(today);
    return AutoBackupResult.saved;
  }

  /// Whether to say that it does not work, which is enough once a day. It may
  /// have failed at night, when nobody was there to hear about it.
  Future<bool> mayTell() async {
    final now = await future;
    final today = Day.of(ref.read(clockProvider)());
    if (now == null || now.toldDay == today) return false;
    await _store(now.after(failed: now.failedDay, told: today, lost: now.lost));
    return true;
  }

  Future<void> _noteBackup(Day today) =>
      ref.read(updateSettingsProvider)((s) => s.having(Setting.lastBackup, today));

  /// Returns the mark of what was saved. Without [force] nothing is written if
  /// the last copy is still there and says the same.
  Future<String> _save(
    AutoBackupState target,
    Day today,
    String password, {
    required bool force,
  }) async {
    final folders = ref.read(folderStoreProvider);
    final (:bytes, :mark) = await ref.read(backupServiceProvider).export(packed: target.sealed);
    if (!force && mark == target.mark) {
      if (BackupHistory.holdsCopy(await folders.names(target.folder))) return mark;
    }
    final name = BackupHistory.nameFor(today, target.sealed ? SealedBackup.extension : 'json');
    await folders.write(
      target.folder,
      name,
      target.sealed
          ? await SealedBackup.seal(bytes, password, await ref.read(scratchFolderProvider)())
          : bytes,
      mimeType: target.sealed ? 'application/octet-stream' : 'application/json',
    );
    final names = await folders.names(target.folder);
    if (!names.contains(name)) throw StateError('The copy is not in the folder');
    for (final name in BackupHistory.outdated(names)) {
      await folders.delete(target.folder, name);
    }
    return mark;
  }
}

final autoBackupProvider = AsyncNotifierProvider<AutoBackup, AutoBackupState?>(AutoBackup.new);
