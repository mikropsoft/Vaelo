import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/widgets/states.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';
import '../support/layout_audit.dart';

void main() {
  setUpAll(loadFonts);

  Future<void> visitAll(
    WidgetTester tester, {
    required Size size,
    required ThemeChoice theme,
    double textScale = 1,
    bool samples = true,
  }) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final app = await AppHarness.start(
      tester,
      now: DateTime(2026, 7, 22, 14, 20),
      samples: samples,
      size: size,
      padding: const EdgeInsets.only(top: 28, bottom: 20),
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.displayName, 'Alexandra')
          .having(Setting.theme, theme),
    );
    for (final route in allRoutes) {
      await app.go(route);
      expect(tester.takeException(), isNull, reason: route);
      expect(find.byType(ErrorState), findsNothing, reason: route);
      final page = find.byType(CustomScrollView).hitTestable();
      if (page.evaluate().isEmpty) continue;
      await tester.fling(page.last, const Offset(0, -900), 2400);
      await app.settle(6);
      expect(tester.takeException(), isNull, reason: '$route after scrolling');
    }
    await app.stop();
  }

  testWidgets('every screen opens on a common phone', (tester) async {
    await visitAll(tester, size: const Size(411, 914), theme: ThemeChoice.dark);
  });

  testWidgets('every screen fits a small phone with large text', (tester) async {
    await visitAll(
      tester,
      size: const Size(320, 568),
      theme: ThemeChoice.light,
      textScale: 1.5,
    );
  });

  testWidgets('every screen fits a tablet', (tester) async {
    await visitAll(tester, size: const Size(1024, 768), theme: ThemeChoice.light);
  });

  testWidgets('every screen has a calm empty state', (tester) async {
    await visitAll(tester, size: const Size(360, 740), theme: ThemeChoice.dark, samples: false);
  });
}
