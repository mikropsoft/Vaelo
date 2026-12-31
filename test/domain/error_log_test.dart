import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/utils/error_log.dart';

void main() {
  late Directory folder;
  setUp(() => folder = Directory.systemTemp.createTempSync('vaelo_errors'));
  tearDown(() => folder.deleteSync(recursive: true));

  test('nothing the user wrote gets into the list', () {
    for (final error in <Object>[
      SqliteException(
        extendedResultCode: 2067,
        message: 'UNIQUE constraint failed: tags.name',
        causingStatement: 'INSERT INTO tags VALUES (?)',
        parametersToStatement: ['secret love'],
      ),
      const FormatException('No number', 'secret love'),
      PlatformException(code: 'file', message: 'secret love.pdf'),
      const FileSystemException('Cannot open', '/storage/secret love.pdf'),
      const BackupFailure(BackupProblem.corrupted, 'secret love'),
      Exception('secret love'),
    ]) {
      expect(
        Trouble.describe(error),
        isNot(contains('secret')),
        reason: '${error.runtimeType}',
      );
    }
    expect(Trouble.describe(StateError('No element')), 'StateError: No element');
  });

  test('the list outlives the app and does not grow forever', () {
    final log = ErrorLog()..add(StateError('early'), StackTrace.current, during: 'starting');
    expect(log.all().single.during, 'starting');
    log.keepIn(folder);
    expect(log.all().single.what, 'StateError: early');
    expect(log.all().single.where.first, contains('error_log_test.dart'));

    final later = ErrorLog()..keepIn(folder);
    for (var i = 0; i < 400; i++) {
      later.add(StateError('number $i'), StackTrace.current);
    }
    expect(later.all().length, inInclusiveRange(ErrorLog.most ~/ 2, ErrorLog.most));
    expect(later.all().first.what, 'StateError: number 399');
    expect(File('${folder.path}/${ErrorLog.fileName}').lengthSync(), lessThan(128 * 1024));
    expect(errorReport(later.all(), version: '1.6.0'), contains('Vaelo 1.6.0'));
    later.clear();
    expect(log.all(), isEmpty);
  });

  test('a damaged line is left out', () {
    File('${folder.path}/${ErrorLog.fileName}').writeAsStringSync('{"at": broken\n');
    final log = ErrorLog()..keepIn(folder);
    expect(log.all(), isEmpty);
    log.add(StateError('new'), null);
    expect(log.all().single.what, 'StateError: new');
  });
}
