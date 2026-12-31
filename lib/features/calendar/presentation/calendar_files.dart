import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../tasks/domain/task.dart';
import '../data/zone_clock.dart';
import '../domain/calendar_event.dart';
import '../domain/ics.dart';
import '../domain/ics_file.dart';

/// Saves all events and open tasks as a file for other calendar apps.
Future<void> exportCalendar(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.dataErrorSave, () async {
      final l10n = context.l10n;
      final files = ref.read(fileStoreProvider);
      final events = ref.read(eventsProvider).value ?? const <CalendarEvent>[];
      final tasks = [
        for (final item in ref.read(tasksProvider).value ?? const <TaskItem>[])
          if (!item.task.isDone) item,
      ];
      if (events.isEmpty && tasks.isEmpty) {
        return Toasts.show(context, l10n.exportNothing, icon: VIcon.info);
      }
      final file = writeIcs(
        events,
        tasks: tasks,
        now: ref.read(clockProvider)(),
        allDayMinutes: ref.read(settingsProvider).allDayReminderMinutes,
      );
      final name = 'vaelo-calendar-${ref.read(todayProvider).iso}.ics';
      if (!await ownerAgrees(ref)) return;
      final saved = await files.save(name, utf8.encode(file), mimeType: 'text/calendar');
      if (saved && context.mounted) Toasts.show(context, l10n.dataExportSaved);
    });

/// Lets the user choose a calendar file and adds what is in it.
Future<void> importCalendar(BuildContext context, WidgetRef ref) =>
    guarded(context, context.l10n.dataErrorRead, () async {
      final bytes = await ref.read(fileStoreProvider).open();
      if (bytes != null && context.mounted) await openCalendar(context, ref, bytes);
    });

/// Adds the events and tasks of a calendar file that are not there yet.
Future<void> openCalendar(BuildContext context, WidgetRef ref, Uint8List bytes) async {
  final l10n = context.l10n;
  final events = ref.read(eventRepositoryProvider);
  final tasks = ref.read(taskRepositoryProvider);
  final file = readIcs(
    utf8.decode(bytes, allowMalformed: true),
    clock: clockOfZone,
    allDayMinutes: ref.read(settingsProvider).allDayReminderMinutes,
  );
  if (file == null) return Toasts.show(context, l10n.calendarFileError, icon: VIcon.alert);
  final known = <Object>{
    for (final e in await events.watchAll().first)
      (e.title, e.startDay, e.startMinutes, e.recurrence != null),
    for (final item in await tasks.watchAll().first)
      if (!item.task.isDone) (item.task.title, item.task.dueDay, item.task.dueMinutes),
  };
  if (!context.mounted) return;
  final newEvents = [
    for (final event in file.events)
      if (event.draft case final d
          when known.add((d.title, d.startDay, d.startMinutes, d.recurrence != null)))
        event,
  ];
  final newTasks = [
    for (final task in file.tasks)
      if (task.draft case final d when known.add((d.title, d.dueDay, d.dueMinutes))) task,
  ];
  final count = newEvents.length + newTasks.length;
  if (count == 0) return Toasts.show(context, l10n.calendarFileNone, icon: VIcon.info);
  final left = file.events.length + file.tasks.length - count;
  final simplified =
      newEvents.where((event) => event.simplified).length +
      newTasks.where((task) => task.simplified).length;
  final ok = await confirmAction(
    context,
    title: l10n.calendarFileTitle(count),
    message: [
      l10n.calendarFileMessage,
      if (left > 0) l10n.calendarFileKnown(left),
      if (simplified > 0) l10n.calendarFileSimplified(simplified),
    ].join('\n\n'),
    confirmLabel: l10n.commonAdd,
    icon: VIcon.calendar,
    destructive: false,
  );
  if (!ok) return;
  final eventIds = await events.addAll([
    for (final event in newEvents) (event.draft, event.skippedDays),
  ]);
  final taskIds = await tasks.addAll([for (final task in newTasks) task.draft]);
  if (!context.mounted) return;
  Toasts.show(
    context,
    l10n.calendarFileAdded(count),
    icon: VIcon.calendar,
    actionLabel: l10n.commonUndo,
    onAction: () {
      unawaited(events.removeAll(eventIds));
      unawaited(tasks.removeAll(taskIds));
    },
  );
}
