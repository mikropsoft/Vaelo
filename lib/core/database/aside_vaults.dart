import 'dart:io';

import 'package:drift/drift.dart' show QueryExecutor;
import 'package:path/path.dart' as p;

import '../utils/clock.dart';
import 'key_store.dart';
import 'open_database.dart';

/// Databases that could not be opened and were replaced. They stay for a
/// while, as a later version or a second try may still be able to read them.
class AsideVaults {
  AsideVaults(this._folder, this._clock);

  static const keepDays = 30;
  static final _pattern = RegExp(r'^vaelo-aside-(\d+)\.db$');

  final Future<Directory> Function() _folder;
  final Clock _clock;

  static String _name(DateTime since) => 'vaelo-aside-${since.millisecondsSinceEpoch}.db';

  /// Moves the current database, which must be closed, out of the way. With
  /// [newRoom] the next one gets a key of its own, for when the one of this
  /// cannot be read.
  Future<void> add({bool newRoom = false}) async {
    final place = await _folder();
    final folder = place.path;
    final name = _name(_clock());
    // The file itself goes last. Without it, the rest means nothing.
    for (final suffix in vaultSuffixes.reversed) {
      final file = File(p.join(folder, '$vaultFileName$suffix'));
      if (file.existsSync()) await file.rename(p.join(folder, '$name$suffix'));
    }
    if (newRoom) {
      openNewRoom(place, vaultFileName, _clock());
    } else if (roomOf(place, name) case final room?) {
      File(p.join(folder, '$vaultFileName$roomSuffix')).writeAsStringSync(room, flush: true);
    }
  }

  /// Since when each of them has been aside, the newest first.
  Future<List<DateTime>> all() async => [
    await for (final file in (await _folder()).list())
      if (_pattern.firstMatch(p.basename(file.path)) case final match?)
        DateTime.fromMillisecondsSinceEpoch(int.parse(match[1]!)),
  ]..sort((a, b) => b.compareTo(a));

  QueryExecutor open(DateTime since) => openVault(_folder, _name(since));

  Future<void> delete(DateTime since) async {
    final folder = await _folder();
    final room = roomOf(folder, _name(since));
    for (final suffix in vaultSuffixes) {
      final file = File(p.join(folder.path, '${_name(since)}$suffix'));
      if (file.existsSync()) await file.delete();
    }
    final used = {
      roomOf(folder, vaultFileName),
      for (final other in await all()) roomOf(folder, _name(other)),
    };
    if (used.contains(room)) return;
    try {
      await deleteVaultKey(room);
    } on Object {
      // A key that cannot be read cannot always be deleted, and opens nothing.
    }
  }

  Future<void> dropOld() async {
    final limit = _clock().subtract(const Duration(days: keepDays));
    for (final since in await all()) {
      if (since.isBefore(limit)) await delete(since);
    }
  }
}
