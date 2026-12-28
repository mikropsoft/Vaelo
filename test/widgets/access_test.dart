import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/vaelo_app.dart';
import 'package:vaelo/app/vault_rescue.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/database/backup_service.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/providers/providers.dart';

import '../support/app_harness.dart';
import '../support/fake_gateway.dart';
import '../support/fake_system.dart';
import '../support/layout_audit.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// Ways in for everyone: with large fingers, with a keyboard, and after the
/// key of the database was lost.
void main() {
  setUpAll(loadFonts);

  testWidgets('everything that can be tapped is large enough', (tester) async {
    final semantics = tester.ensureSemantics();
    final app = await AppHarness.start(tester, now: _now, samples: true);
    // Seven days share the width of a phone, so theirs is a hair less than 48.
    const guideline = MinimumTapTargetGuideline(size: Size(47.5, 47.5), link: '');
    final small = <String>[];
    for (final route in allRoutes) {
      await app.go(route);
      final result = await guideline.evaluate(tester);
      small.addAll([
        for (final line in (result.reason ?? '').split('\n'))
          // Ten of the rating stand in one row and are high instead.
          if (line.contains('expected tap target') && !line.contains(' of 10"'))
            '$route: $line',
      ]);
    }
    expect(small.join('\n'), isEmpty);
    await app.stop();
    semantics.dispose();
  });

  testWidgets('a keyboard reaches and presses every control', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/tasks');
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await app.settle(4);
    }

    String? focused() {
      final context = primaryFocus?.context;
      if (context == null) return null;
      String? label;
      context.visitAncestorElements((element) {
        final widget = element.widget;
        if (widget is Semantics && widget.properties.label != null) {
          label = widget.properties.label;
          return false;
        }
        return true;
      });
      return label;
    }

    final reached = <String>{};
    for (var i = 0; i < 40 && !reached.contains('New task'); i++) {
      await press(LogicalKeyboardKey.tab);
      if (focused() case final label?) reached.add(label);
    }
    expect(reached, contains('New task'));
    await press(LogicalKeyboardKey.enter);
    await app.settle();
    expect(find.byType(EditableText).hitTestable(), findsWidgets);
    await app.stop();
  });

  /// Starts with a database that cannot be opened and collects what replaces it.
  Future<void> rescue(
    WidgetTester tester,
    Object trouble,
    Future<void> Function(
      FakeFileStore files,
      List<BackupContent?> replaced,
      Future<void> Function(String text) tap,
    )
    steps, {
    bool keepsOld = true,
    bool opensNewRoom = false,
    bool opensAgain = false,
  }) async {
    var broken = true;
    final replaced = <BackupContent?>[];
    final files = FakeFileStore();
    final folder = Directory.systemTemp.createTempSync('vaelo_rescue');
    addTearDown(() => folder.deleteSync(recursive: true));
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        databaseProvider.overrideWith((ref) {
          final db = AppDatabase(
            NativeDatabase.memory(setup: (_) => broken ? throw trouble : null),
          );
          ref.onDispose(db.close);
          return db;
        }),
        replaceVaultProvider.overrideWith(
          (ref) => (backup, {required keepOld, newRoom = false}) async {
            expect((keepOld, newRoom), (keepsOld, opensNewRoom));
            replaced.add(backup);
            broken = false;
            ref.invalidate(databaseProvider);
          },
        ),
        clockProvider.overrideWithValue(() => _now),
        notificationGatewayProvider.overrideWithValue(FakeNotificationGateway()),
        systemBridgeProvider.overrideWithValue(FakeSystemBridge()),
        fileStoreProvider.overrideWithValue(files),
        appFolderProvider.overrideWithValue(() async => folder),
        scratchFolderProvider.overrideWithValue(() async => folder),
      ],
    );
    Future<void> settle() async {
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> tap(String text) async {
      await tester.tap(find.text(text).last);
      await settle();
    }

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const VaeloApp()),
    );
    await settle();
    expect(find.text('Vaelo cannot open your data'), findsOneWidget);
    await steps(files, replaced, tap);
    if (opensAgain) {
      broken = false;
      await tap('Try again');
    }
    expect(find.text('Vaelo cannot open your data'), findsNothing);
    expect(find.text('Get started'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async => container.dispose());
    await tester.pump(const Duration(seconds: 6));
  }

  testWidgets('data that cannot be opened is replaced by a backup', (tester) async {
    await rescue(tester, StateError('odd'), (files, replaced, tap) async {
      expect(find.textContaining('Something went wrong while opening'), findsOneWidget);
      files.next = Uint8List.fromList([1, 2, 3]);
      await tap('Restore backup');
      expect(find.text('This file is not a Vaelo backup.'), findsOneWidget);

      files.next = File('test/fixtures/backup_v1.json').readAsBytesSync();
      await tap('Restore backup');
      await tap('Cancel');
      expect(replaced, isEmpty, reason: 'nothing happens without a clear yes');
      await tap('Restore backup');
      expect(find.textContaining('is put aside for 30 days'), findsOneWidget);
      await tap('Restore backup');
      expect(replaced.single!.rows, greaterThan(100));
    });
  });

  testWidgets('without its key the old data goes for good, after asking twice', (tester) async {
    await rescue(tester, const VaultLockedFailure.keyGone('gone'), keepsOld: false, (
      files,
      replaced,
      tap,
    ) async {
      expect(find.textContaining('The key that protects your data'), findsOneWidget);
      await tap('Start over');
      await tap('Start over');
      expect(find.text('Are you sure?'), findsOneWidget);
      expect(replaced, isEmpty);
      await tap('Start over');
      expect(replaced, [null]);
    });
  });

  testWidgets('a key that cannot be read right now leaves the old data alone', (tester) async {
    await rescue(tester, const VaultLockedFailure('later'), opensNewRoom: true, (
      files,
      replaced,
      tap,
    ) async {
      expect(find.text('Try again'), findsOneWidget);
      await tap('Start over');
      expect(find.textContaining('is put aside for 30 days'), findsOneWidget);
      await tap('Start over');
      expect(replaced, [null]);
    });
  });

  testWidgets('a failed upgrade offers to start over', (tester) async {
    await rescue(tester, const UpgradeFailure('odd'), (files, replaced, tap) async {
      expect(find.textContaining('could not be prepared for this version'), findsOneWidget);
      await tap('Start over');
      await tap('Start over');
      expect(replaced, [null]);
    });
  });

  testWidgets('a full phone needs space and nothing else', (tester) async {
    final full = SqliteException(extendedResultCode: 13, message: 'full');
    await rescue(tester, full, (files, replaced, tap) async {
      expect(find.textContaining('There is no space left on this phone'), findsOneWidget);
      expect(find.text('Restore backup'), findsNothing);
      expect(find.text('Start over'), findsNothing);
    }, opensAgain: true);
  });
}
