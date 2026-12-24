import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/l10n/formats.dart';
import 'package:vaelo/core/notifications/reminder_actions.dart';
import 'package:vaelo/core/notifications/reminder_planner.dart';
import 'package:vaelo/core/notifications/reminder_sync.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/home_widget.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/recurrence.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/fake_gateway.dart';
import '../support/test_vault.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final formats = Formats(l10n: english, currency: 'USD', use24Hour: true);

  /// Without the reminder to back up, which is always there.
  const quiet = AppSettings(onboarded: true, mutedTopics: {ReminderTopic.backup});

  Future<List<PlannedReminder>> plan(TestVault v, [AppSettings settings = quiet]) async =>
      ReminderPlanner(
        now: v.now,
        settings: settings,
        formats: formats,
      ).plan(await v.snapshot());

  Future<int> habit(TestVault v, {int minutes = 1200, int target = 1}) => v.habits.save(
    HabitDraft(
      name: 'Read',
      hue: Hue.leaf,
      icon: 'book',
      targetCount: target,
      startDay: v.today,
      reminderMinutes: minutes,
    ),
  );
  Future<int> task(TestVault v, String title, {int days = 5}) => v.tasks.save(
    TaskDraft(title: title, dueDay: v.today.addDays(days), dueMinutes: 600, reminderOffset: 0),
  );

  group('the plan', () {
    test('reaches two months ahead for habits and the journal', () async {
      final v = TestVault();
      await habit(v);
      final habits = await plan(v);
      expect(habits, hasLength(60));
      expect(habits.last.day, v.today.addDays(59));
      final journal = await plan(
        v,
        const AppSettings(
          mutedTopics: {ReminderTopic.backup, ReminderTopic.habits},
          journalMinutes: 1260,
        ),
      );
      expect(journal, hasLength(60));
      expect(journal.map((r) => r.id).toSet(), hasLength(60));
    });

    test('leaves out what is paused, written or done', () async {
      final v = TestVault();
      final id = await habit(v);
      await v.habits.pause(id, until: v.today.addDays(9));
      expect((await plan(v)).first.day, v.today.addDays(10));

      await v.journal.save(JournalDraft(day: v.today, highlight: 'Sun'));
      final settings = quiet.copyWith(
        journalMinutes: () => 1260,
        reviewMinutes: () => 1080,
        mutedTopics: {ReminderTopic.backup, ReminderTopic.habits},
      );
      final rest = await plan(v, settings);
      expect(rest.first.topic, ReminderTopic.journal);
      expect(rest.first.when, v.today.addDays(1).at(1260));
      final reviews = rest.where((r) => r.topic == ReminderTopic.review);
      expect(reviews.first.when, Day(2026, 3, 15).at(1080), reason: 'the last day of the week');
      expect(reviews.first.route, '/review?week=2026-03-09');
    });

    test('knows every date of a repeating event, and the next far one', () async {
      final v = TestVault();
      EventDraft event(String title, RecurrenceUnit unit, Day start) => EventDraft(
        title: title,
        startDay: start,
        endDay: start,
        hue: Hue.sky,
        reminderOffset: 0,
        recurrence: Recurrence(unit: unit),
      );
      await v.events.save(event('Lesson', RecurrenceUnit.weekly, v.today));
      await v.events.save(event('Birthday', RecurrenceUnit.yearly, Day(1990, 1, 5)));
      final all = await plan(v);
      expect(all.where((r) => r.title == 'Lesson'), hasLength(8));
      expect(all.where((r) => r.title == 'Birthday').first.day, Day(2027, 1, 5));
      expect(all.map((r) => r.id).toSet(), hasLength(all.length));
    });

    test('asks for a backup a month after the last one', () async {
      final v = TestVault();
      expect(await plan(v, const AppSettings()), isEmpty, reason: 'nothing to lose yet');
      await v.tasks.setDone(await v.tasks.save(const TaskDraft(title: 'A')), done: true);
      final first = (await plan(v, const AppSettings())).single;
      expect(first.day ?? Day.of(first.when), v.today.addDays(30));
      expect(first.body, english.notifyBackupNever);
      final later = await plan(v, AppSettings(lastBackup: v.today.addDays(-40)));
      expect(Day.of(later.single.when), v.today.addDays(20));
    });

    test('is not crowded out by many habits', () async {
      final v = TestVault();
      for (var i = 0; i < 12; i++) {
        await habit(v, minutes: 600 + i);
      }
      await task(v, 'Far away', days: 50);
      final all = await plan(v);
      expect(all, hasLength(ReminderPlanner.limit));
      expect(all.where((r) => r.title == 'Far away'), hasLength(1));
    });
  });

  group('Android', () {
    late TestVault v;
    late FakeNotificationGateway gateway;
    late Directory folder;

    setUp(() async {
      v = TestVault();
      gateway = FakeNotificationGateway();
      folder = Directory.systemTemp.createTempSync('vaelo_reminders');
      addTearDown(() => folder.deleteSync(recursive: true));
      await v.settings.save(quiet);
    });

    List<dynamic> around() => [
      notificationGatewayProvider.overrideWithValue(gateway),
      clockProvider.overrideWithValue(() => v.now),
      appFolderProvider.overrideWithValue(() async => folder),
    ];

    Future<ProviderContainer> open() async {
      final container = ProviderContainer(
        retry: (_, _) => null,
        overrides: [
          databaseProvider.overrideWithValue(v.db),
          use24HourProvider.overrideWithValue(true),
          ...around().cast(),
        ],
      );
      addTearDown(container.dispose);
      container.listen(snapshotProvider, (_, _) {});
      await container.read(settingsStreamProvider.future);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      return container;
    }

    Future<void> press(ReminderAction action, PlannedReminder reminder) =>
        answerAlone(action, reminder, v.db, overrides: around().cast());

    test('is only told what has changed', () async {
      await habit(v);
      final far = await task(v, 'Far');
      final app = await open();
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduled, hasLength(61));
      final before = gateway.scheduleCalls;
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduleCalls, before);
      await v.tasks.reschedule([far], v.today.addDays(6));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduleCalls, before + 1);

      final again = await open();
      await again.read(reminderSyncProvider).run();
      expect(gateway.scheduleCalls, before + 3, reason: 'only the next two days at a start');

      v.now = v.now.add(const Duration(days: 1));
      final tomorrow = await open();
      final calls = gateway.scheduleCalls;
      await tomorrow.read(reminderSyncProvider).run();
      expect(gateway.scheduleCalls, calls + 61, reason: 'everything once a day');
    });

    test('may refuse one without losing the others', () async {
      await task(v, 'Bad', days: 1);
      await task(v, 'Good', days: 2);
      gateway.refused.add('Bad');
      final app = await open();
      final onError = FlutterError.onError;
      final errors = <Object>[];
      FlutterError.onError = (details) => errors.add(details.exception);
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduled.values.single.title, 'Good');
      gateway.refused.clear();
      await app.read(reminderSyncProvider).run();
      FlutterError.onError = onError;
      expect(errors, hasLength(1));
      expect(gateway.scheduled, hasLength(2), reason: 'it is tried again');
    });

    test('takes back what is no longer needed, but not a snoozed one', () async {
      final id = await task(v, 'Call', days: 0);
      final app = await open();
      await app.read(reminderSyncProvider).run();
      final reminder = gateway.scheduled.values.single;
      v.now = v.today.at(605);
      await app.read(reminderSyncProvider).snooze(reminder);
      final snoozed = gateway.scheduled.values.last;
      expect(snoozed.when, v.now.add(const Duration(hours: 1)));
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduled.keys, contains(snoozed.id));
      await v.tasks.setDone(id, done: true);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduled, isEmpty);
    });

    test('can finish a task while the app is closed', () async {
      final id = await v.tasks.save(
        TaskDraft(
          title: 'Water the plants',
          dueDay: v.today,
          dueMinutes: 600,
          reminderOffset: 0,
          recurrence: const Recurrence(unit: RecurrenceUnit.daily),
        ),
      );
      File('${folder.path}/${HomeWidget.markerName}').createSync();
      await press(ReminderAction.done, (await plan(v)).single);
      final data = await v.snapshot();
      expect(data.tasks.singleWhere((t) => t.id == id).task.isDone, isTrue);
      expect(gateway.scheduled.values.single.day, v.today.addDays(1), reason: 'the next one');
      final widget = File('${folder.path}/${HomeWidget.fileName}').readAsStringSync();
      final days = (jsonDecode(widget) as Map<String, dynamic>)['days'] as Map<String, dynamic>;
      expect((days[v.today.iso] as Map<String, dynamic>)['count'], '1/1');
      expect(jsonEncode(days[v.today.addDays(1).iso]), contains('Water the plants'));
    });

    test('counts a habit up once per press and never beyond its target', () async {
      await habit(v, target: 2);
      final reminder = (await plan(v)).first;
      expect(reminder.doneLabel, '+1');
      for (var i = 0; i < 3; i++) {
        await press(ReminderAction.done, reminder);
      }
      expect((await v.snapshot()).habitProgress.single.countOn(v.today), 2);
      expect(gateway.scheduled.values.first.day, v.today.addDays(1));
    });

    test('is asked to come back later', () async {
      await task(v, 'Call', days: 0);
      final reminder = (await plan(v)).single;
      v.now = v.today.at(601);
      await press(ReminderAction.snooze, reminder);
      final later = gateway.scheduled.values.single;
      expect(later.when, v.now.add(const Duration(hours: 1)));
      expect(later.title, 'Call');
      v.now = v.today.at(662);
      await press(ReminderAction.snooze, later);
      expect(gateway.scheduled.values.single.when, v.now.add(const Duration(hours: 1)));
    });
  });

  test('a reminder survives the way through Android', () {
    final reminder = PlannedReminder(
      id: 7,
      topic: ReminderTopic.habits,
      when: DateTime(2026, 3, 11, 20),
      title: 'Read "Dune"',
      body: 'Zeit für dich ☀',
      route: '/habits/3',
      sourceId: 3,
      day: Day(2026, 3, 11),
      doneLabel: '+1',
    );
    final back = PlannedReminder.read(7, reminder.payload)!;
    expect(back.payload, reminder.payload);
    expect(PlannedReminder.routeOf(reminder.payload), '/habits/3');
    expect(PlannedReminder.routeOf('/focus'), '/focus', reason: 'the focus timer');
    expect(PlannedReminder.read(7, '{"topic":"x"}'), isNull);
  });

  group('the home screen widget', () {
    Future<Map<String, dynamic>> describe(TestVault v, {bool hidden = false}) async =>
        jsonDecode(
          jsonEncode(
            HomeWidget.describe(
              await v.snapshot(),
              now: v.now,
              formats: formats,
              hidden: hidden,
            ),
          ),
        ) as Map<String, dynamic>;

    test('shows the open things of a week', () async {
      final v = TestVault();
      await v.tasks.save(TaskDraft(title: 'Call Mum', dueDay: v.today, dueMinutes: 1080));
      await v.tasks.setDone(
        await v.tasks.save(TaskDraft(title: 'Shop', dueDay: v.today)),
        done: true,
      );
      final days = (await describe(v))['days'] as Map<String, dynamic>;
      expect(days, hasLength(7));
      expect(days[v.today.iso], {
        'title': formats.weekdayDate(v.today),
        'count': '1/2',
        'items': [
          {'time': '18:00', 'title': 'Call Mum'},
        ],
      });
      expect((days[v.today.addDays(1).iso] as Map)['message'], english.widgetFree);
    });

    test('names nothing while the app is locked', () async {
      final v = TestVault();
      await v.tasks.save(TaskDraft(title: 'Secret', dueDay: v.today));
      final content = jsonEncode(await describe(v, hidden: true));
      expect(content, isNot(contains('Secret')));
      expect(content, contains(english.widgetOpenCount(1)));
    });
  });
}
