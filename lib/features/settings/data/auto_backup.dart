import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;

import '../../../core/database/sealed_backup.dart';
import '../../../core/domain/day.dart';
import '../../../core/files/folder_store.dart';
import '../../../core/providers/providers.dart';

/// Where the automatic backup goes and how it went the last time.
class AutoBackupState {
  const AutoBackupState({
    required this.folder,
    required this.name,
    required this.sealed,
    this.lastDay,
    this.failedDay,
  });

  factory AutoBackupState.fromJson(Map<String, dynamic> json) => AutoBackupState(
    folder: json['folder'] as String,
    name: json['name'] as String,
    sealed: json['sealed'] as bool,
    lastDay: Day.tryParse(json['lastDay'] as String? ?? ''),
    failedDay: Day.tryParse(json['failedDay'] as String? ?? ''),
  );

  final String folder;
  final String name;

  /// Whether the copies have a password.
  final bool sealed;
  final Day? lastDay;

  /// Set while the last try has failed.
  final Day? failedDay;

  AutoBackupState after({Day? saved, Day? failed}) => AutoBackupState(
    folder: folder,
    name: name,
    sealed: sealed,
    lastDay: saved ?? lastDay,
    failedDay: failed,
  );

  Map<String, Object?> toJson() => {
    'folder': folder,
    'name': name,
    'sealed': sealed,
    'lastDay': ?lastDay?.iso,
    'failedDay': ?failedDay?.iso,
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
  static const _storage = FlutterSecureStorage();

  /// How many copies stay in the folder.
  static const keep = 7;
  static final _ownName = RegExp(r'^vaelo-auto-\d{4}-\d{2}-\d{2}\.(json|vaelo)$');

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
      return null;
    }
  }

  Future<File> _file() async =>
      File(p.join((await ref.read(appFolderProvider)()).path, fileName));

  Future<void> _store(AutoBackupState? next) async {
    final file = await _file();
    if (next != null) {
      file.writeAsStringSync(jsonEncode(next.toJson()), flush: true);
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
    final next = AutoBackupState(
      folder: picked.folder,
      name: picked.name,
      sealed: password.isNotEmpty,
      lastDay: today,
    );
    try {
      await _save(next, today, password);
    } on Object {
      if (picked.folder != before?.folder) await _release(picked.folder);
      return false;
    }
    if (next.sealed) {
      await _storage.write(key: _passwordKey, value: password);
    } else {
      await _storage.delete(key: _passwordKey);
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
    await _storage.delete(key: _passwordKey);
    await _release(before.folder);
  }

  Future<void> _release(String folder) async {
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
    _running = true;
    try {
      final password = before.sealed ? await _storage.read(key: _passwordKey) : '';
      if (password == null) throw StateError('The password of the backup is gone');
      await _save(before, today, password);
      await _store(before.after(saved: today));
    } on Object {
      await _store(before.after(failed: today));
      return AutoBackupResult.failed;
    } finally {
      _running = false;
    }
    await _noteBackup(today);
    return AutoBackupResult.saved;
  }

  Future<void> _noteBackup(Day today) =>
      ref.read(updateSettingsProvider)((s) => s.copyWith(lastBackup: () => today));

  Future<void> _save(AutoBackupState target, Day today, String password) async {
    final folders = ref.read(folderStoreProvider);
    final json = await ref.read(backupServiceProvider).export();
    await folders.write(
      target.folder,
      'vaelo-auto-${today.iso}.${target.sealed ? SealedBackup.extension : 'json'}',
      target.sealed
          ? await SealedBackup.seal(json, password, await ref.read(scratchFolderProvider)())
          : utf8.encode(json),
      mimeType: target.sealed ? 'application/octet-stream' : 'application/json',
    );
    final own = (await folders.names(target.folder)).where(_ownName.hasMatch).sorted();
    for (final name in own.take(max(0, own.length - keep))) {
      await folders.delete(target.folder, name);
    }
  }
}

final autoBackupProvider = AsyncNotifierProvider<AutoBackup, AutoBackupState?>(AutoBackup.new);
