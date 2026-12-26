import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/focus/presentation/focus_controller.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../test/support/app_harness.dart';

/// Renders the real app, filled through its own database, into
/// `assets/screenshots/raw`.
///
///     flutter test tool/capture_screens_test.dart
void main() {
  final folder = Platform.environment['VAELO_SCREENS'] ?? 'assets/screenshots/raw';
  setUpAll(() async {
    await loadFonts();
    await loadScriptFonts();
  });

  Future<void> shoot(
    WidgetTester tester,
    ThemeChoice theme,
    Map<String, Future<void> Function(AppHarness app)> screens, {
    AppSettings settings = const AppSettings(displayName: 'Alex'),
  }) async {
    final app = await AppHarness.start(
      tester,
      now: DateTime(2026, 7, 22, 14, 20),
      samples: true,
      ratio: 1080 / 411.4286,
      size: const Size(411.4286, 914.2857),
      padding: const EdgeInsets.only(top: 32, bottom: 18),
      shadows: true,
      settings: settings.copyWith(onboarded: true, theme: theme),
    );
    for (final MapEntry(key: name, value: open) in screens.entries) {
      await open(app);
      await app.settle();
      await app.capture('$folder/$name.png');
    }
    await app.stop();
  }

  Future<void> Function(AppHarness) at(String route) =>
      (app) => app.go(route);
  Future<void> Function(AppHarness) item(String route, String title) => (app) async {
    await app.go(route);
    await app.tap(find.text(title));
  };

  testWidgets('dark', (tester) async {
    await shoot(tester, ThemeChoice.dark, {
      '01-dashboard': at('/'),
      '02-tasks': at('/tasks'),
      '03-task-details': item('/tasks', 'Finish the quarterly presentation'),
      '04-habits': at('/habits'),
      '05-habit-details': at('/habits/1'),
      '06-goals': at('/goals'),
      '07-goal-details': at('/goals/2'),
      '08-notes': at('/notes'),
      '09-note-editor': item('/notes', 'Kyoto in four days'),
      '10-finance': at('/finance'),
      '11-subscriptions': at('/finance/subscriptions'),
      '12-budgets': at('/finance/budgets'),
      '13-statistics': at('/statistics'),
      '14-calendar': at('/calendar'),
      '15-journal': at('/journal'),
      '16-weekly-review': at('/review'),
      '17-achievements': at('/achievements'),
      '18-timeline': at('/timeline'),
      '19-spaces': at('/spaces'),
      '20-settings': at('/settings'),
      '21-focus-session': (app) async {
        await app.container.read(focusControllerProvider).start();
        app.now = app.now.add(const Duration(minutes: 9));
        app.container.read(nowProvider.notifier).refresh();
        await app.go('/focus/session');
      },
      '33-search': (app) async {
        await app.go('/search');
        await tester.enterText(find.byType(EditableText).hitTestable().first, 'gr');
      },
      '34-data': at('/settings/data'),
    });
  });

  testWidgets('light', (tester) async {
    await shoot(tester, ThemeChoice.light, {
      '22-dashboard-light': at('/'),
      '23-tasks-light': at('/tasks'),
      '24-habits-light': at('/habits'),
      '25-goals-light': at('/goals'),
      '26-finance-light': at('/finance'),
      '27-statistics-light': at('/statistics'),
      '28-calendar-light': at('/calendar'),
      '35-statistics-year': item('/statistics', 'Year'),
    });
  });

  for (final (code, name, currency, theme, screen, route) in [
    ('ar', 'ليلى', 'SAR', ThemeChoice.dark, '29-dashboard-arabic', '/'),
    ('ja', '葵', 'JPY', ThemeChoice.light, '30-tasks-japanese', '/tasks'),
    ('de', 'Emma', 'EUR', ThemeChoice.light, '31-finance-german', '/finance'),
    ('hi', 'आरव', 'INR', ThemeChoice.dark, '32-habits-hindi', '/habits'),
  ]) {
    testWidgets(code, (tester) async {
      await shoot(tester, theme, {
        screen: at(route),
      }, settings: AppSettings(displayName: name, localeCode: code, currency: currency));
    });
  }
}
