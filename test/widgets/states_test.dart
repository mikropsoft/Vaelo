import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/vaelo_app.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/theme/theme.dart';
import 'package:vaelo/features/achievements/presentation/celebration_layer.dart';
import 'package:vaelo/features/achievements/presentation/unlock_watcher.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/app_harness.dart';
import '../support/fake_gateway.dart';
import '../support/fake_system.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

void main() {
  setUpAll(loadFonts);

  testWidgets('a database that cannot be opened is explained and can be retried', (
    tester,
  ) async {
    var broken = true;
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        databaseProvider.overrideWith((ref) {
          final db = AppDatabase(
            NativeDatabase.memory(
              setup: (_) => broken ? throw StateError('the key is missing') : null,
            ),
          );
          ref.onDispose(db.close);
          return db;
        }),
        clockProvider.overrideWithValue(() => _now),
        notificationGatewayProvider.overrideWithValue(FakeNotificationGateway()),
        systemBridgeProvider.overrideWithValue(FakeSystemBridge()),
        appFolderProvider.overrideWithValue(() async => Directory.systemTemp),
      ],
    );
    Future<void> settle() async {
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const VaeloApp()),
    );
    await settle();
    expect(find.text('Vaelo cannot open your data'), findsOneWidget);
    expect(find.textContaining('the key is missing'), findsNothing);

    broken = false;
    await tester.tap(find.text('Try again'));
    await settle();
    expect(find.text('Get started'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async => container.dispose());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the chosen theme applies at once and survives a restart', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.theme, ThemeChoice.light),
    );
    Brightness shown() =>
        tester.element(find.byType(CustomScrollView).hitTestable().last).colors.brightness;
    await app.go('/settings');
    expect(shown(), Brightness.light);
    await app.tap(find.text('Dark'));
    expect(shown(), Brightness.dark);
    await app.restart();
    expect(shown(), Brightness.dark);

    await app.go('/settings');
    await app.tap(find.text('System'));
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await app.settle();
    expect(shown(), Brightness.light);
    tester.platformDispatcher.clearPlatformBrightnessTestValue();
    await app.stop();
  });

  testWidgets('dark can be pure black', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.theme, ThemeChoice.dark),
    );
    VaeloColors shown() =>
        tester.element(find.byType(CustomScrollView).hitTestable().last).colors;
    await app.go('/settings');
    expect(shown().base, isNot(const Color(0xFF000000)));
    await app.scrollTo(find.text('Pure black'));
    await app.tap(find.bySemanticsLabel('Pure black').last);
    expect((shown().base, shown().glow), (const Color(0xFF000000), 0));
    await app.restart();
    expect(shown().base, const Color(0xFF000000));
    await tester.runAsync(
      () async => app.container.read(updateSettingsProvider)(
        (s) => s.having(Setting.theme, ThemeChoice.light),
      ),
    );
    await app.settle();
    expect(shown().base, isNot(const Color(0xFF000000)), reason: 'light stays light');
    await app.stop();
  });

  testWidgets('a badge is celebrated once and never again', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final tasks = app.container.read(taskRepositoryProvider);
    final id = await tester.runAsync(() async {
      final id = await tasks.save(const TaskDraft(title: 'Call home'));
      await tasks.setDone(id, done: true);
      return id;
    });
    await app.settle();
    expect(app.container.read(celebrationProvider), isNotEmpty);
    expect(
      find.descendant(of: find.byType(CelebrationLayer), matching: find.text('Continue')),
      findsOneWidget,
    );
    await app.tap(find.text('Continue').last);
    await tester.runAsync(() async {
      await tasks.setDone(id!, done: false);
      await tasks.setDone(id, done: true);
    });
    await app.settle();
    await app.restart();
    expect(app.container.read(celebrationProvider), isEmpty);
    await app.go('/achievements');
    expect(find.text('30 XP'), findsOneWidget, reason: '10 for the task, 20 for the badge');
    await app.stop();
  });

  testWidgets('the language can be fixed or follow the device', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/settings');
    expect(find.text('Same as device'), findsOneWidget);
    await app.tap(find.text('Language'));
    await app.tap(find.text('English'));
    expect(app.container.read(settingsProvider).localeCode, 'en');
    expect(find.text('Same as device'), findsNothing);
    expect(find.text('English'), findsOneWidget);
    await app.stop();
  });
}
