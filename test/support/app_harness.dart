import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:vaelo/app/router.dart';
import 'package:vaelo/app/vaelo_app.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/theme/typography.dart';
import 'package:vaelo/features/onboarding/data/sample_data.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import 'fake_gateway.dart';

/// The whole app on an in-memory database with a clock the test controls.
class AppHarness {
  AppHarness._(this.tester, this.db, this.gateway, this._now)
    : container = _wire(db, gateway, _now);

  final WidgetTester tester;
  final AppDatabase db;
  final FakeNotificationGateway gateway;
  final List<DateTime> _now;
  ProviderContainer container;
  final _frame = GlobalKey();

  DateTime get now => _now.single;
  set now(DateTime value) => _now[0] = value;

  static Future<AppHarness> start(
    WidgetTester tester, {
    required DateTime now,
    bool samples = false,
    AppSettings settings = const AppSettings(onboarded: true),
    Size size = const Size(411, 914),
    double ratio = 1,
    EdgeInsets padding = EdgeInsets.zero,
    bool shadows = false,
  }) async {
    debugDisableShadows = !shadows;
    PackageInfo.setMockInitialValues(
      appName: 'Vaelo',
      packageName: 'com.vaelo.app',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tester.view
      ..physicalSize = size * ratio
      ..devicePixelRatio = ratio
      ..padding = _viewPadding(padding, ratio)
      ..viewPadding = _viewPadding(padding, ratio);
    addTearDown(tester.view.reset);

    final clock = [now];
    final gateway = FakeNotificationGateway();
    final db = AppDatabase(NativeDatabase.memory());
    final harness = AppHarness._(tester, db, gateway, clock);
    await tester.runAsync(() async {
      await db.customSelect('SELECT 1').get();
      if (samples) {
        final language = lookupAppLocalizations(parseLocale(settings.localeCode ?? 'en'));
        await SampleData(db, language, now, currency: settings.currency).load();
      }
      await harness.container.read(settingsRepositoryProvider).save(settings);
    });
    await harness._show();
    return harness;
  }

  static ProviderContainer _wire(
    AppDatabase db,
    FakeNotificationGateway gateway,
    List<DateTime> now,
  ) => ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      databaseProvider.overrideWithValue(db),
      clockProvider.overrideWithValue(() => now.single),
      notificationGatewayProvider.overrideWithValue(gateway),
    ],
  );

  /// Ends the process and starts it again [after] some time, keeping the data.
  Future<void> restart({Duration after = Duration.zero}) async {
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await settle(2);
    now = now.add(after);
    container = _wire(db, gateway, _now);
    await _show();
  }

  Future<void> _show() async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: RepaintBoundary(key: _frame, child: const VaeloApp()),
      ),
    );
    await settle();
  }

  static FakeViewPadding _viewPadding(EdgeInsets p, double ratio) => FakeViewPadding(
    left: p.left * ratio,
    top: p.top * ratio,
    right: p.right * ratio,
    bottom: p.bottom * ratio,
  );

  /// How long each round of [settle] waits for work outside the frame. Zero
  /// is much faster and enough for reading from the database.
  Duration breath = const Duration(milliseconds: 2);

  /// Lets database work and animations finish.
  Future<void> settle([int rounds = 14]) async {
    for (var i = 0; i < rounds; i++) {
      await tester.runAsync(() => Future<void>.delayed(breath));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> go(String route) async {
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .popUntil((route) => route.settings is Page);
    container.read(routerProvider).go('/');
    await settle(4);
    const tabs = {'/', '/tasks', '/habits', '/spaces'};
    if (tabs.contains(route)) {
      container.read(routerProvider).go(route);
    } else {
      unawaited(container.read(routerProvider).push<void>(route));
    }
    await settle();
  }

  /// Scrolls the front page down until [finder] is built and visible.
  Future<void> scrollTo(Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      240,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView).hitTestable().last,
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await settle(2);
  }

  Future<void> tap(Finder finder) async {
    // Centred, as page and sheet headers cover the top of what scrolls below.
    await Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
    await tester.pump();
    await tester.tap(finder);
    await settle();
  }

  Future<void> capture(String path) async {
    final boundary = _frame.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: tester.view.devicePixelRatio);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      final file = File(path)..createSync(recursive: true);
      await file.writeAsBytes(png!.buffer.asUint8List());
    });
  }

  /// Takes the app down and closes what it opened.
  Future<void> stop() async {
    debugDisableShadows = true;
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await tester.runAsync(db.close);
    await tester.pump(const Duration(seconds: 1));
  }
}

bool _fontsLoaded = false;

/// Tests draw boxes instead of letters unless the real fonts are loaded.
Future<void> loadFonts() async {
  if (_fontsLoaded) return;
  _fontsLoaded = true;
  for (final (family, prefix) in [('Inter', 'Inter-'), ('InterDisplay', 'InterDisplay-')]) {
    final loader = FontLoader(family);
    for (final file in Directory('assets/fonts').listSync().whereType<File>()) {
      final name = file.uri.pathSegments.last;
      if (name.startsWith(prefix) && name.endsWith('.ttf')) {
        loader.addFont(file.readAsBytes().then(ByteData.sublistView));
      }
    }
    await loader.load();
  }
}

/// Fonts for the scripts Inter lacks, where the computer has them. Android
/// brings its own, and without any of these such letters are drawn as boxes.
Future<void> loadScriptFonts() async {
  const places = {
    'Arabic': [
      'C:/Windows/Fonts/segoeui.ttf',
      '/usr/share/fonts/truetype/noto/NotoSansArabic-Regular.ttf',
    ],
    'Devanagari': [
      'C:/Windows/Fonts/Nirmala.ttc',
      '/usr/share/fonts/truetype/noto/NotoSansDevanagari-Regular.ttf',
    ],
    'Japanese': [
      'C:/Windows/Fonts/YuGothM.ttc',
      '/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc',
    ],
    'Korean': ['C:/Windows/Fonts/malgun.ttf'],
    'Chinese': ['C:/Windows/Fonts/msyh.ttc'],
    'Taiwanese': ['C:/Windows/Fonts/msjh.ttc'],
  };
  final families = <String>[];
  for (final MapEntry(key: family, value: paths) in places.entries) {
    final file = paths.map(File.new).where((file) => file.existsSync()).firstOrNull;
    if (file == null) continue;
    await (FontLoader(family)..addFont(file.readAsBytes().then(ByteData.sublistView))).load();
    families.add(family);
  }
  VaeloText.fallback = families;
}
