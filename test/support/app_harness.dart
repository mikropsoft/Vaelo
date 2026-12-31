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
import 'package:vaelo/core/widgets/controls.dart';
import 'package:vaelo/features/achievements/presentation/unlock_watcher.dart';
import 'package:vaelo/features/export/data/paper_printer.dart';
import 'package:vaelo/features/onboarding/data/sample_data.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import 'app_version.dart';
import 'fake_gateway.dart';
import 'fake_printer.dart';
import 'fake_system.dart';

/// The whole app on an in-memory database with a clock the test controls.
class AppHarness {
  AppHarness._(this.tester, this.db, this._now, this.folder);

  final WidgetTester tester;
  final AppDatabase db;
  final gateway = FakeNotificationGateway();
  final system = FakeSystemBridge();
  final files = FakeFileStore();
  final folders = FakeFolderStore();
  final photos = FakePhotoStore();
  final printer = FakePaperPrinter();

  /// Where the app keeps its files.
  final Directory folder;
  final List<DateTime> _now;
  late ProviderContainer container = _wire();
  final _frame = GlobalKey();

  /// How long the phone has been on, which setting its clock does not change.
  Duration sinceBoot = Duration.zero;

  DateTime get now => _now.single;
  set now(DateTime value) => _now[0] = value;

  static Future<AppHarness> start(
    WidgetTester tester, {
    required DateTime now,
    bool samples = false,
    AppSettings? settings,
    Size size = const Size(411, 914),
    double ratio = 1,
    EdgeInsets padding = EdgeInsets.zero,
    bool shadows = false,
  }) async {
    debugDisableShadows = !shadows;
    final (:version, :build) = appVersion();
    PackageInfo.setMockInitialValues(
      appName: 'Vaelo',
      packageName: 'com.vaelo.app',
      version: version,
      buildNumber: build,
      buildSignature: '',
    );
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tester.view
      ..physicalSize = size * ratio
      ..devicePixelRatio = ratio
      ..padding = _viewPadding(padding, ratio)
      ..viewPadding = _viewPadding(padding, ratio);
    addTearDown(tester.view.reset);

    final chosen = settings ?? AppSettings().having(Setting.onboarded, true);
    final folder = Directory.systemTemp.createTempSync('vaelo_app');
    addTearDown(() => folder.deleteSync(recursive: true));
    final db = AppDatabase(NativeDatabase.memory());
    final harness = AppHarness._(tester, db, [now], folder);
    await tester.runAsync(() async {
      await db.customSelect('SELECT 1').get();
      if (samples) {
        final language = lookupAppLocalizations(parseLocale(chosen.localeCode ?? 'en'));
        await SampleData(db, language, now, currency: chosen.currency).load();
      }
      await harness.container.read(settingsRepositoryProvider).save(chosen);
    });
    await harness._show();
    return harness;
  }

  ProviderContainer _wire() => ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      databaseProvider.overrideWithValue(db),
      clockProvider.overrideWithValue(() => now),
      notificationGatewayProvider.overrideWithValue(gateway),
      stopwatchProvider.overrideWithValue(() => FakeStopwatch(() => sinceBoot)),
      systemBridgeProvider.overrideWithValue(system),
      fileStoreProvider.overrideWithValue(files),
      appFolderProvider.overrideWithValue(() async => folder),
      scratchFolderProvider.overrideWithValue(() async => folder),
      folderStoreProvider.overrideWithValue(folders),
      photoStoreProvider.overrideWithValue(photos),
      paperPrinterProvider.overrideWithValue(printer),
    ],
  );

  /// Ends the process and starts it again [after] some time, keeping the data.
  Future<void> restart({Duration after = Duration.zero}) async {
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await settle(2);
    now = now.add(after);
    container = _wire();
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

  /// Longer than any message stays on the screen.
  Future<void> waitForMessages() async {
    await tester.pump(const Duration(seconds: 9));
    await settle(4);
  }

  /// Badges earned along the way open on top; closes them like a user would.
  Future<void> dismissCelebrations() async {
    await settle();
    while (container.read(celebrationProvider).isNotEmpty) {
      await tap(find.text('Continue').last);
    }
  }

  /// Tries every choice of every switch inside [area] and calls [look] each time.
  Future<void> tryChoices(Finder area, {void Function()? look}) async {
    final switches = find.descendant(
      of: area,
      matching: find.byWidgetPredicate((widget) => widget is SegmentedGlass<Object?>),
    );
    for (var i = 0; i < switches.evaluate().length; i++) {
      final labels = [
        for (final segment in tester.widget<SegmentedGlass<Object?>>(switches.at(i)).segments)
          segment.label,
      ];
      for (final label in [...labels.reversed, ...labels]) {
        await tap(find.descendant(of: switches.at(i), matching: find.text(label)));
        look?.call();
      }
    }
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
    // Long enough for the last message to have gone.
    await tester.pump(const Duration(seconds: 9));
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
