import 'dart:io';

import 'package:drift/drift.dart' show QueryExecutor;
import 'package:path/path.dart' as p;

import '../utils/clock.dart';
import 'open_database.dart';

/// Databases that could not be opened and were replaced. They stay for a
/// while, as a later version or a second try may still be able to read them.
/// Their key is the one of the current database.
class AsideVaults {
  AsideVaults(this._folder, this._clock);

  static const keepDays = 30;
  static final _pattern = RegExp(r'^vaelo-aside-(\d+)\.db$');

  final Future<Directory> Function() _folder;
  final Clock _clock;

  static String _name(DateTime since) => 'vaelo-aside-${since.millisecondsSinceEpoch}.db';

  /// Moves the current database, which must be closed, out of the way.
  Future<void> add() async {
    final folder = (await _folder()).path;
    final name = _name(_clock());
    // The file itself goes last. Without it, the rest means nothing.
    for (final suffix in vaultSuffixes.reversed) {
      final file = File(p.join(folder, '$vaultFileName$suffix'));
      if (file.existsSync()) await file.rename(p.join(folder, '$name$suffix'));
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
    final folder = (await _folder()).path;
    for (final suffix in vaultSuffixes) {
      final file = File(p.join(folder, '${_name(since)}$suffix'));
      if (file.existsSync()) await file.delete();
    }
  }

  Future<void> dropOld() async {
    final limit = _clock().subtract(const Duration(days: keepDays));
    for (final since in await all()) {
      if (since.isBefore(limit)) await delete(since);
    }
  }
}
