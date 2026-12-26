import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../core/domain/day.dart';
import '../core/l10n/formats.dart';
import '../core/notifications/planned_reminder.dart';
import '../core/providers/providers.dart';
import '../core/system/system_bridge.dart';
import '../features/calendar/domain/agenda.dart';
import '../features/dashboard/domain/today_overview.dart';
import '../features/dashboard/presentation/create_sheet.dart' show quickEntry;
import '../features/settings/domain/app_settings.dart';
import '../features/statistics/domain/data_snapshot.dart';
import '../features/tasks/domain/task.dart';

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

  static const _days = 7;
  static const _lines = 8;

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
      final content = jsonEncode(
        describe(
          data,
          now: _ref.read(clockProvider)(),
          formats: _ref.read(formatsProvider),
          hidden: _ref.read(settingsProvider).appLock,
        ),
      );
      // The widget itself changes the file when something is ticked off in it.
      final file = File(p.join(folder.path, fileName));
      if (file.existsSync() && await file.readAsString() == content) return;
      // Moving it into place is what tells the widget to look again.
      final fresh = File(p.join(folder.path, '$fileName.new'));
      await fresh.writeAsString(content, flush: true);
      await fresh.rename(file.path);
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
      final open = stillToDo(data, day, now);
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
              {..._when(item, day, formats), 'title': _title(item, day), ..._tap(item, day)},
          ],
        'habits': _habits(data, day, formats, hidden: hidden),
      };
    }

    return {
      'entries': {
        for (final entry in AppEntry.values)
          if (entry.starts) entry.name: quickEntry(entry, l10n).label,
      },
      'stale': l10n.widgetStale,
      'days': {
        for (var offset = 0; offset < _days; offset++)
          data.today.addDays(offset).iso: page(offset),
      },
    };
  }

  /// The widget with the habits keeps showing those that are done, below what
  /// is still open.
  static Map<String, Object?> _habits(
    DataSnapshot data,
    Day day,
    Formats formats, {
    required bool hidden,
  }) {
    final l10n = formats.l10n;
    final habits = agendaFor(
      data,
      day,
      kinds: const {AgendaKind.habit},
    ).whereType<HabitAgenda>().toList();
    final (done, open) = (
      [...habits.where((item) => item.progress.isDoneOn(day))],
      [...habits.where((item) => !item.progress.isDoneOn(day))],
    );
    return {
      'title': l10n.navHabits,
      if (habits.isNotEmpty) 'count': '${done.length}/${habits.length}',
      if (habits.isEmpty)
        'message': l10n.widgetFree
      else if (hidden)
        'message': open.isEmpty ? l10n.widgetAllDone : l10n.widgetOpenCount(open.length)
      else
        'items': [
          for (final item in open.take(_lines))
            {'title': _title(item, day), ..._tap(item, day)},
          for (final item in done.take(max(0, _lines - open.length)))
            {'title': _title(item, day), 'done': true},
        ],
    };
  }

  static Map<String, Object?> _when(AgendaItem item, Day day, Formats formats) {
    if (item case TaskAgenda(item: TaskItem(:final task)) when task.dueDay != day) {
      return {'time': formats.relative(task.dueDay!, day), 'late': true};
    }
    return {if (item.minutes case final minutes?) 'time': formats.time(minutes)};
  }

  static String _title(AgendaItem item, Day day) => switch (item) {
    HabitAgenda(:final progress) when progress.targetOn(day) > 1 =>
      '${item.title}  ${progress.countOn(day)}/${progress.targetOn(day)}',
    _ => item.title,
  };

  /// What a tap on the circle tells the app, and whether that finishes it.
  static Map<String, Object?> _tap(AgendaItem item, Day day) {
    final (topic, id, last) = switch (item) {
      TaskAgenda(:final item) => (ReminderTopic.tasks, item.id, true),
      HabitAgenda(:final progress) when progress.isTapped(day) => (
        ReminderTopic.habits,
        progress.habit.id,
        progress.countOn(day) + 1 >= progress.targetOn(day),
      ),
      _ => (null, 0, false),
    };
    if (topic == null) return const {};
    final reminder = PlannedReminder(
      id: 0,
      topic: topic,
      when: day.at(0),
      title: '',
      body: '',
      route: '',
      sourceId: id,
      day: day,
    );
    return {'tap': reminder.payload, 'last': last};
  }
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
