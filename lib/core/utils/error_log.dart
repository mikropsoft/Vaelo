import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show CouldNotRollBackException, DriftWrappedException;
import 'package:drift/native.dart' show SqliteException;
import 'package:flutter/services.dart' show PlatformException;

import '../domain/failures.dart';

/// Something that went wrong, without a word of what the user has written.
class Trouble {
  const Trouble({required this.at, required this.what, this.during, this.where = const []});

  factory Trouble.of(Object error, StackTrace? stack, {required DateTime at, String? during}) =>
      Trouble(at: at, what: describe(error), during: during, where: _placesIn(stack));

  static Trouble? fromLine(String line) {
    try {
      final json = jsonDecode(line) as Map<String, dynamic>;
      return Trouble(
        at: DateTime.parse(json['at'] as String).toLocal(),
        what: json['what'] as String,
        during: json['during'] as String?,
        where: [...json['where'] as List<dynamic>].cast(),
      );
    } on Object {
      return null;
    }
  }

  final DateTime at;
  final String what;

  /// What the app was doing, in the words of the programmer.
  final String? during;

  /// The places in the code, the innermost first.
  final List<String> where;

  String toLine() => jsonEncode({
    'at': at.toUtc().toIso8601String(),
    'what': what,
    'during': ?during,
    'where': where,
  });

  /// The kind of error. Messages only where they are known to come from the
  /// code: others may repeat a text, an amount or the name of a file.
  static String describe(Object error) => switch (error) {
    SqliteException(:final extendedResultCode, :final message) =>
      'SqliteException $extendedResultCode: $message',
    DriftWrappedException(:final cause?) => describe(cause),
    CouldNotRollBackException(:final cause) => 'CouldNotRollBack: ${describe(cause)}',
    VaultLockedFailure(:final cause) => 'VaultLockedFailure: ${describe(cause)}',
    UpgradeFailure(:final cause) => 'UpgradeFailure: ${describe(cause)}',
    BackupFailure(:final problem) => 'BackupFailure: ${problem.name}',
    PlatformException(:final code) => 'PlatformException: $code',
    TypeError() => 'TypeError: ${_firstLine('$error')}',
    StateError(:final message) => 'StateError: ${_firstLine(message)}',
    AssertionError(:final message?) => 'AssertionError: ${_firstLine('$message')}',
    FileSystemException(:final osError) =>
      '${error.runtimeType}: ${osError?.errorCode ?? '?'} ${osError?.message ?? ''}'.trim(),
    _ => '${error.runtimeType}',
  };

  static String _firstLine(String text) {
    final line = text.trim().split('\n').first;
    return line.length <= 200 ? line : '${line.substring(0, 200)}…';
  }

  static const _mostPlaces = 12;
  static final _place = RegExp(r'^#\d+\s+(.+)$');

  static List<String> _placesIn(StackTrace? stack) => [
    for (final line in '${stack ?? ''}'.split('\n'))
      if (_place.firstMatch(line.trim()) case final match?) match[1]!,
  ].take(_mostPlaces).toList();
}

/// The last errors on this phone. They stay there until their owner looks at
/// them, saves them or clears the list.
class ErrorLog {
  static const fileName = 'errors.log';
  static const most = 60;
  static const _mostBytes = 96 * 1024;

  final _here = <Trouble>[];
  File? _file;

  /// From now on the list is kept in [folder], where the last one still is.
  void keepIn(Directory folder) {
    _file = File('${folder.path}/$fileName');
    final early = [..._here];
    _here.clear();
    early.forEach(_write);
  }

  void add(Object error, StackTrace? stack, {String? during}) =>
      _write(Trouble.of(error, stack, at: DateTime.now(), during: during));

  void _write(Trouble trouble) {
    final file = _file;
    if (file == null) {
      _here.add(trouble);
      if (_here.length > most) _here.removeAt(0);
      return;
    }
    try {
      if (file.existsSync() && file.lengthSync() > _mostBytes) {
        final last = all().take(most ~/ 2).toList().reversed;
        file.writeAsStringSync([for (final old in last) '${old.toLine()}\n'].join());
      }
      // The app and its helper in the background both add lines.
      file.writeAsStringSync('${trouble.toLine()}\n', mode: FileMode.append, flush: true);
    } on FileSystemException {
      // Without space for it there is nothing to be done.
    }
  }

  /// The newest first.
  List<Trouble> all() {
    final file = _file;
    if (file == null) return _here.reversed.toList();
    if (!file.existsSync()) return const [];
    final lines = const LineSplitter().convert(
      utf8.decode(file.readAsBytesSync(), allowMalformed: true),
    );
    return [for (final line in lines.reversed.take(most)) ?Trouble.fromLine(line)];
  }

  void clear() {
    _here.clear();
    final file = _file;
    if (file != null && file.existsSync()) file.deleteSync();
  }
}

/// One for each process, as errors come from places that know nothing else.
final errorLog = ErrorLog();

/// The list as a text to pass on, with what a programmer has to know about the
/// phone.
String errorReport(List<Trouble> all, {required String version}) => [
  'Vaelo $version, ${Platform.operatingSystem} ${Platform.operatingSystemVersion}',
  for (final trouble in all) ...[
    '',
    '${trouble.at.toUtc().toIso8601String()}  ${trouble.what}',
    if (trouble.during case final during?) '  $during',
    for (final place in trouble.where) '  $place',
  ],
  '',
].join('\n');
