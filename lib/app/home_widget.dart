import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../core/providers/providers.dart';
import '../core/utils/trouble.dart';
import 'widget_content.dart';

/// Feeds the widgets on the home screen.
///
/// VaeloWidget.kt draws them from a small file with the next days, also while
/// the app is closed, and ticks things off through the same way as the buttons
/// on reminders. The file only exists while there is a widget.
class HomeWidget {
  HomeWidget(this._ref);

  /// Shared with WidgetFile.kt.
  static const fileName = 'home_widget.json';
  static const markerName = 'home_widget.on';

  final Ref _ref;
  Timer? _debounce;

  void request() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), run);
  }

  void dispose() => _debounce?.cancel();

  Future<void> run() async {
    try {
      final folder = await _ref.read(appFolderProvider)();
      if (!File(p.join(folder.path, markerName)).existsSync()) return;
      final data = _ref.read(snapshotProvider).value;
      if (data == null) return;
      final categories = await _ref.read(categoryRepositoryProvider).watchAll().first;
      final content = jsonEncode(
        WidgetContent(
          data,
          categories: {for (final category in categories) category.id: category},
          now: _ref.read(clockProvider)(),
          formats: _ref.read(formatsProvider),
          settings: _ref.read(settingsProvider),
        ).toJson(),
      );
      // The widget itself changes the file when something is ticked off in it.
      final file = File(p.join(folder.path, fileName));
      if (file.existsSync() && await file.readAsString() == content) return;
      // Moving it into place is what tells the widget to look again.
      final fresh = File(p.join(folder.path, '$fileName.new'));
      await fresh.writeAsString(content, flush: true);
      await fresh.rename(file.path);
    } on Object catch (error, stack) {
      reportTrouble(error, stack, 'widget');
    }
  }
}

final homeWidgetProvider = Provider<HomeWidget>((ref) {
  final widget = HomeWidget(ref);
  ref.onDispose(widget.dispose);
  ref.listen(
    snapshotProvider.select(
      (data) => switch (data.value) {
        // What WidgetContent reads.
        final data? => (
          data.today,
          data.tasks,
          data.habitProgress,
          data.events,
          data.entries,
          data.budgets,
          data.moneyMonths,
        ),
        null => null,
      },
    ),
    (_, parts) {
      if (parts != null) widget.request();
    },
    fireImmediately: true,
  );
  ref.listen(categoriesProvider, (_, _) => widget.request());
  ref.listen(formatsProvider, (_, _) => widget.request());
  ref.listen(
    settingsProvider.select((s) => (s.appLock, s.hideTitles, s.theme, s.aura, s.pureBlack)),
    (_, _) => widget.request(),
  );
  return widget;
});
