import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../features/calendar/domain/agenda.dart';
import '../../features/dashboard/domain/today_overview.dart';
import '../../features/statistics/domain/data_snapshot.dart';
import '../domain/day.dart';
import '../l10n/formats.dart';
import '../providers/providers.dart';

/// Feeds the widget on the home screen.
///
/// TodayWidget.kt draws it from a small file with the next days, also while
/// the app is closed. The file only exists while there is a widget.
class HomeWidget {
  HomeWidget(this._ref);

  /// Shared with TodayWidget.kt.
  static const fileName = 'home_widget.json';
  static const markerName = 'home_widget.on';

  static const _days = 7;
  static const _lines = 8;

  final Ref _ref;
  Timer? _debounce;
  String? _written;

  void request() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), run);
  }

  void dispose() => _debounce?.cancel();

  Future<void> run() async {
    try {
      final folder = await _ref.read(appFolderProvider)();
      if (!File(p.join(folder.path, markerName)).existsSync()) {
        _written = null;
        return;
      }
      final data = _ref.read(snapshotProvider).value;
      if (data == null) return;
      final content = jsonEncode(
        describe(
          data,
          now: _ref.read(clockProvider)(),
          formats: _ref.read(formatsProvider),
          hidden: _ref.read(settingsProvider).appLock,
        ),
      );
      if (content == _written) return;
      // Moving it into place is what tells the widget to look again.
      final fresh = File(p.join(folder.path, '$fileName.new'));
      await fresh.writeAsString(content, flush: true);
      await fresh.rename(p.join(folder.path, fileName));
      _written = content;
    } on Object catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(exception: error, stack: stack, library: 'vaelo widget'),
      );
    }
  }

  /// With [hidden], only how much there is to do and not what.
  static Map<String, Object?> describe(
    DataSnapshot data, {
    required DateTime now,
    required Formats formats,
    required bool hidden,
  }) {
    final l10n = formats.l10n;
    final overview = TodayOverview(data, now);
    Map<String, Object?> page(int offset) {
      final day = data.today.addDays(offset);
      final open = [
        for (final item in agendaFor(
          data,
          day,
          kinds: const {AgendaKind.event, AgendaKind.task, AgendaKind.habit},
        ))
          if (_isOpen(item, now, today: offset == 0)) item,
      ];
      return {
        'title': formats.weekdayDate(day),
        if (offset == 0 && overview.plannedCount > 0)
          'count': '${overview.doneCount}/${overview.plannedCount}',
        if (open.isEmpty)
          'message': offset == 0 && overview.plannedCount > 0
              ? l10n.widgetAllDone
              : l10n.widgetFree
        else if (hidden)
          'message': l10n.widgetOpenCount(open.length)
        else
          'items': [
            for (final item in open.take(_lines))
              {
                if (item.minutes case final minutes?) 'time': formats.time(minutes),
                'title': switch (item) {
                  EventAgenda(:final event) => event.title,
                  TaskAgenda(:final item) => item.task.title,
                  HabitAgenda(:final progress) => progress.habit.name,
                  GoalAgenda() || RenewalAgenda() => '',
                },
              },
          ],
      };
    }

    return {
      'add': l10n.tasksNew,
      'stale': l10n.widgetStale,
      'days': {
        for (var offset = 0; offset < _days; offset++)
          data.today.addDays(offset).iso: page(offset),
      },
    };
  }

  static bool _isOpen(AgendaItem item, DateTime now, {required bool today}) => switch (item) {
    EventAgenda(:final date) => !today || !date.isOver(now),
    TaskAgenda(:final item) => !item.task.isDone,
    HabitAgenda(:final progress) => !today || !progress.isDoneOn(Day.of(now)),
    _ => false,
  };
}

final homeWidgetProvider = Provider<HomeWidget>((ref) {
  final widget = HomeWidget(ref);
  ref.onDispose(widget.dispose);
  ref.listen(snapshotProvider, (_, next) {
    if (next.hasValue) widget.request();
  }, fireImmediately: true);
  ref.listen(formatsProvider, (_, _) => widget.request());
  ref.listen(settingsProvider.select((s) => s.appLock), (_, _) => widget.request());
  return widget;
});
