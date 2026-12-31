import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/error_watch.dart';
import 'app/upkeep.dart';
import 'app/vaelo_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  watchForErrors();
  // While developing, the red screen says more.
  if (!kDebugMode) ErrorWidget.builder = (_) => const BrokenPart();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  LicenseRegistry.addLicense(() async* {
    final inter = await rootBundle.loadString('assets/fonts/Inter-LICENSE.txt');
    yield LicenseEntryWithLineBreaks(const ['Inter'], inter);
  });
  runApp(
    ProviderScope(
      // A failed database read is shown with a retry button instead of being
      // repeated behind the user's back.
      retry: (_, _) => null,
      observers: const [TroubleObserver()],
      child: const VaeloApp(),
    ),
  );
}

/// Android calls this about once a day, see DailyCare.kt.
@pragma('vm:entry-point')
Future<void> dailyUpkeep() {
  WidgetsFlutterBinding.ensureInitialized();
  watchForErrors();
  return keepUp();
}
