import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/home_widget.dart';
import 'package:vaelo/app/reminder_actions.dart';
import 'package:vaelo/app/widget_content.dart';
import 'package:vaelo/core/database/app_database.dart' show DeviceRowsCompanion;
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/l10n/formats.dart';
import 'package:vaelo/core/notifications/notification_id.dart';
import 'package:vaelo/core/notifications/reminder_planner.dart';
import 'package:vaelo/core/notifications/reminder_sync.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/focus_alarm.dart';
import 'package:vaelo/features/achievements/domain/achievement.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/focus/domain/focus.dart';
import 'package:vaelo/features/focus/presentation/focus_controller.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/fake_gateway.dart';
import '../support/test_vault.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final formats = Formats(l10n: english, currency: 'USD', use24Hour: true);

  /// Without the reminder to back up, which is always there.
  final quiet = AppSettings().having(Setting.onboarded, true).having(Setting.mutedTopics, {
    ReminderTopic.backup,
  });

  Future<List<PlannedReminder>> plan(TestVault v, [AppSettings? settings]) async =>
      ReminderPlanner(
        now: v.now,
        settings: settings ?? quiet,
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
        AppSettings()
            .having(Setting.mutedTopics, {ReminderTopic.backup, ReminderTopic.habits})
            .having(Setting.journalMinutes, 1260),
      );
      expect(journal, hasLength(60));
      expect(journal.map((r) => r.id).toSet(), hasLength(60));
    });

    test('speaks up as often as a task asks for', () async {
      final v = TestVault();
      final ids = [
        for (final title in ['Pack', 'Fly'])
          await v.tasks.save(
            TaskDraft(
              title: title,
              dueDay: v.today.addDays(3),
              dueMinutes: 600,
              reminderOffset: 0,
              extraReminders: const [30, 60, 1440, 2880],
            ),
          ),
      ];
      final reminders = await plan(v);
      expect(reminders, hasLength(10));
      expect(reminders.map((r) => r.id).toSet(), hasLength(10));
      expect(reminders.every((r) => NotificationId.isPlanned(r.id)), isTrue);
      final due = v.today.addDays(3).at(600);
      expect(
        reminders
            .where((r) => r.sourceId == ids.first)
            .map((r) => due.difference(r.when).inMinutes),
        unorderedEquals([0, 30, 60, 1440, 2880]),
      );
      await v.tasks.setDone(ids.first, done: true);
      expect(await plan(v), hasLength(5));
    });

    test('names nothing if titles are hidden', () async {
      final v = TestVault();
      await habit(v);
      await task(v, 'See the doctor');
      final reminders = await plan(v, quiet.having(Setting.hideTitles, true));
      expect(reminders, isNotEmpty);
      for (final reminder in reminders) {
        final said = reminder.title + reminder.body;
        expect(said, isNot(contains('doctor')));
        expect(said, isNot(contains('Read')));
        expect(reminder.route, isNot('/'), reason: 'it still leads there');
      }
    });

    test('leaves out what is paused, written or done', () async {
      final v = TestVault();
      final id = await habit(v);
      await v.habits.pause(id, until: v.today.addDays(9));
      expect((await plan(v)).first.day, v.today.addDays(10));

      await v.journal.save(JournalDraft(day: v.today, highlight: 'Sun'));
      final settings = quiet
          .having(Setting.journalMinutes, 1260)
          .having(Setting.reviewMinutes, 1080)
          .having(Setting.mutedTopics, {ReminderTopic.backup, ReminderTopic.habits});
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
      expect(await plan(v, AppSettings()), isEmpty, reason: 'nothing to lose yet');
      await v.tasks.setDone(await v.tasks.save(const TaskDraft(title: 'A')), done: true);
      final first = (await plan(v, AppSettings())).single;
      expect(first.day ?? Day.of(first.when), v.today.addDays(30));
      expect(first.body, english.notifyBackupNever);
      final later = await plan(
        v,
        AppSettings().having(Setting.lastBackup, v.today.addDays(-40)),
      );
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
      while (!container.read(snapshotProvider).hasValue) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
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

    test('goes on with the break after the app was closed', () async {
      final id = await task(v, 'Write');
      final app = await open();
      final focus = app.read(focusControllerProvider);
      await focus.start(round: 2, aim: (taskId: id, habitId: null));
      final notice = gateway.scheduled.values.single;
      final back = PlannedReminder.read(notice.id, notice.payload)!;
      expect(back.nextStep, (phase: FocusPhase.shortBreak, round: 2));
      app.dispose();

      // Nobody in this process knows any more which phase has ended.
      v.now = v.now.add(const Duration(minutes: 26));
      await answerAlone(ReminderAction.focusEnd, null, v.db, overrides: around().cast());
      expect(await v.focus.loadActive(), isNull);
      await press(ReminderAction.focusNext, back);
      final active = (await v.focus.loadActive())!;
      expect((active.phase, active.round), (FocusPhase.shortBreak, 2));
      expect(active.taskId, id);
    });

    test('begins the next phase by itself while the app is closed', () async {
      await v.settings.save(quiet.having(Setting.focusPlan, const FocusPlan(autoStart: true)));
      final app = await open();
      await app.read(focusControllerProvider).start();
      final alarm = File('${folder.path}/${FocusAlarm.fileName}');
      final end = v.now.add(const Duration(minutes: 25));
      final moment = int.parse(alarm.readAsStringSync());
      expect(
        moment,
        inInclusiveRange(end.millisecondsSinceEpoch, end.millisecondsSinceEpoch + 999),
      );
      app.dispose();

      v.now = DateTime.fromMillisecondsSinceEpoch(moment);
      await answerAlone(ReminderAction.focusEnd, null, v.db, overrides: around().cast());
      final active = (await v.focus.loadActive())!;
      expect(active.phase, FocusPhase.shortBreak);
      expect((await v.focus.watchSessions().first).single.elapsedSeconds, 1500);
      expect(
        int.parse(alarm.readAsStringSync()),
        greaterThan(v.now.add(const Duration(minutes: 5)).millisecondsSinceEpoch - 1),
        reason: 'and Android is asked to call again at the end of the break',
      );
      await answerAlone(ReminderAction.focusPause, null, v.db, overrides: around().cast());
      expect(alarm.readAsStringSync(), '0');
    });

    test('lets the day be kept in order while nobody opens the app', () async {
      await v.finance.saveSubscription(
        SubscriptionDraft(
          name: 'Music',
          amount: 90000,
          cycle: BillingCycle.weekly,
          hue: Hue.leaf,
          startDay: v.today.addDays(-6),
        ),
      );
      await v.finance.setBudget(categoryId: null, amount: 80000);
      final old = await v.tasks.save(const TaskDraft(title: 'Old'));
      await v.tasks.delete(old);
      await v.db
          .into(v.db.deviceRows)
          .insert(DeviceRowsCompanion.insert(key: 'budgetNotice:all:2026-02-01', value: '1'));
      v.now = v.now.add(const Duration(days: 40));
      await habit(v);
      await answerAlone(ReminderAction.upkeep, null, v.db, overrides: around().cast());

      final data = await v.snapshot();
      expect(data.entries, hasLength(6), reason: 'one for each week');
      expect(await v.trash.watchAll().first, isEmpty);
      expect(gateway.shown.single.route, '/finance');
      expect(gateway.scheduled, isNotEmpty);
      expect(File('${folder.path}/${HomeWidget.fileName}').existsSync(), isFalse);
      final notes = [
        for (final row in await v.db.select(v.db.deviceRows).get())
          if (row.key.startsWith('budgetNotice:')) row.key,
      ];
      expect(notes, ['budgetNotice:all:2026-04-01'], reason: 'old ones are gone');

      await answerAlone(ReminderAction.upkeep, null, v.db, overrides: around().cast());
      expect((await v.snapshot()).entries, hasLength(6));
      expect(gateway.shown, hasLength(1), reason: 'once is enough');
    });

    test('leaves the daily work to the app if it is open', () async {
      final work = Completer<void>();
      final done = <ReminderAction>[];
      final port = ReminderActionPort((action, reminder) async {
        await work.future;
        done.add(action);
      });
      addTearDown(port.close);
      var answered = false;
      final answer = answerFromOutside(
        ReminderAction.upkeep,
        null,
      ).then((_) => answered = true);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(answered, isFalse, reason: 'the phone would go back to sleep');
      work.complete();
      await answer;
      expect(done, [ReminderAction.upkeep]);
    });

    test('plans everything again in another time zone', () async {
      await habit(v);
      final app = await open();
      await app.read(reminderSyncProvider).run();
      final right = {...gateway.scheduled};
      final calls = gateway.scheduleCalls;
      gateway.zoneChanged = true;
      await app.read(reminderActionsProvider).run(ReminderAction.refresh, null);
      await app.read(reminderSyncProvider).run();
      expect(gateway.scheduleCalls, calls + 60);
      app.dispose();

      // While it was closed the clock went on by an hour.
      for (final MapEntry(key: id, value: reminder) in right.entries) {
        gateway.scheduled[id] = PlannedReminder(
          id: id,
          topic: reminder.topic,
          when: reminder.when.add(const Duration(hours: 1)),
          title: reminder.title,
          body: reminder.body,
          route: reminder.route,
          sourceId: reminder.sourceId,
          day: reminder.day,
        );
      }
      await answerAlone(ReminderAction.refresh, null, v.db, overrides: around().cast());
      expect(
        gateway.scheduled.values.map((r) => r.when).toSet(),
        right.values.map((r) => r.when).toSet(),
      );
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

  test('goals speak up a week before, on their day and for each milestone', () async {
    final v = TestVault();
    final id = await v.goals.save(
      GoalDraft(
        title: 'Marathon',
        hue: Hue.leaf,
        startDay: v.today,
        endDay: v.today.addDays(20),
        milestones: [MilestoneDraft(title: 'Half', dueDay: v.today.addDays(10))],
      ),
    );
    await v.goals.save(
      GoalDraft(title: 'Soon', hue: Hue.leaf, startDay: v.today, endDay: v.today.addDays(3)),
    );
    final all = await plan(v);
    expect(
      [for (final r in all) (r.title, Day.of(r.when).difference(v.today))],
      [('Soon', 3), ('Half', 10), ('Marathon', 13), ('Marathon', 20)],
    );
    expect(all.last.route, '/goals/$id');
    expect(all.map((r) => r.id).toSet(), hasLength(4));
    final muted = quiet.having(Setting.mutedTopics, {
      ReminderTopic.backup,
      ReminderTopic.goals,
    });
    expect(await plan(v, muted), isEmpty);

    final planner = ReminderPlanner(now: v.now, settings: quiet, formats: formats);
    expect(planner.isOpen(all.last, await v.snapshot()), isTrue);
    await v.goals.setCompleted(id, completed: true);
    expect(planner.isOpen(all.last, await v.snapshot()), isFalse);
  });

  test('the morning tells what the day holds', () async {
    final v = TestVault();
    final settings = quiet.having(Setting.summaryMinutes, 480);
    expect(await plan(v, settings), isEmpty, reason: 'an empty day needs no words');
    for (var i = 1; i <= 7; i++) {
      await v.tasks.save(TaskDraft(title: 'Task $i', dueDay: v.today.addDays(1)));
    }
    final first = (await plan(v, settings)).first;
    expect(first.when, v.today.addDays(1).at(480));
    expect(
      first.body,
      'Task 7  ·  Task 6  ·  Task 5  ·  Task 4  ·  Task 3  ·  ${english.reviewMore(2)}',
    );
    final hidden = (await plan(v, settings.having(Setting.hideTitles, true))).first;
    expect(hidden.body, english.widgetOpenCount(7), reason: 'names stay inside');
  });

  test('reminders have no buttons if the lock should not be passed by', () async {
    final v = TestVault();
    await task(v, 'Call Mum');
    final wish = quiet.having(Setting.hideButtons, true);
    expect((await plan(v, wish)).single.doneLabel, isNotNull, reason: 'there is no lock');
    final reminder = (await plan(v, wish.having(Setting.appLock, true))).single;
    expect((reminder.doneLabel, reminder.snoozeLabel), (null, null));
    expect(reminder.route, startsWith('/tasks/'));
  });

  test('a reminder comes back after the chosen time', () async {
    final v = TestVault();
    await task(v, 'Call Mum');
    final settings = quiet.having(Setting.snoozeMinutes, 15);
    final reminder = (await plan(v, settings)).single;
    expect(reminder.snoozeLabel, english.notifyActionSnooze(formats.duration(15)));
    final again = ReminderPlanner(
      now: v.now,
      settings: settings,
      formats: formats,
    ).snoozed(reminder);
    expect(again.when, v.now.add(const Duration(minutes: 15)));
  });

  group('the home screen widget', () {
    Future<Map<String, dynamic>> describe(TestVault v, [AppSettings? settings]) async =>
        jsonDecode(
          jsonEncode(
            WidgetContent(
              await v.snapshot(),
              categories: {
                for (final category in await v.categories.watchAll().first)
                  category.id: category,
              },
              now: v.now,
              formats: formats,
              settings: settings ?? AppSettings(),
            ).toJson(),
          ),
        ) as Map<String, dynamic>;

    Future<Map<String, dynamic>> part(TestVault v, String name, {int offset = 0}) async =>
        (((await describe(v))['days'] as Map)[v.today.addDays(offset).iso] as Map)[name]
            as Map<String, dynamic>;

    test('shows the open things of a week', () async {
      final v = TestVault();
      final call = await v.tasks.save(
        TaskDraft(title: 'Call Mum', dueDay: v.today, dueMinutes: 1080),
      );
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
          {
            'time': '18:00',
            'title': 'Call Mum',
            'route': '/tasks/$call',
            'tap': isNotEmpty,
            'last': true,
          },
        ],
        'habits': {'title': english.navHabits, 'message': english.widgetFree},
        'events': {'title': english.moduleCalendar, 'message': english.widgetFree},
        'budget': {'title': english.financeBudgets, 'message': english.financeBudgetsEmpty},
      });
      final [late] = (days[v.today.addDays(1).iso] as Map)['items'] as List;
      expect(late, containsPair('late', true), reason: 'it is still open the day after');
    });

    test('begins with what is overdue and says when nothing is left', () async {
      final v = TestVault();
      expect(
        ((await describe(v))['days'] as Map)[v.today.iso],
        containsPair('message', english.widgetFree),
      );
      await v.tasks.save(TaskDraft(title: 'Today', dueDay: v.today, dueMinutes: 1080));
      await v.tasks.save(TaskDraft(title: 'Rent', dueDay: v.today.addDays(-3)));
      final glasses = await habit(v, target: 8);
      await v.habits.setCount(glasses, v.today, 3);
      final pages = await habit(v, target: 60);
      final items =
          (((await describe(v))['days'] as Map)[v.today.iso] as Map)['items'] as List<dynamic>;
      expect(items.first, allOf(containsPair('title', 'Rent'), containsPair('late', true)));
      final counted = items.cast<Map<String, dynamic>>().where(
        (i) => '${i['title']}'.contains('/'),
      );
      expect(counted.map((i) => i['title']), ['Read  3/8', 'Read  0/60']);
      expect(counted.first['last'], isFalse, reason: 'one glass does not finish it');
      expect(counted.last, isNot(contains('tap')), reason: 'nobody taps sixty times');
      expect(pages, isPositive);
    });

    test('lists the habits of the day on their own', () async {
      final v = TestVault();
      await v.tasks.save(TaskDraft(title: 'Call Mum', dueDay: v.today));
      final read = await habit(v);
      await v.habits.setCount(read, v.today, 1);
      await habit(v, target: 8);
      final habits =
          (((await describe(v))['days'] as Map)[v.today.iso] as Map)['habits'] as Map;
      expect(habits['count'], '1/2');
      final [open, done] = habits['items'] as List<dynamic>;
      expect(open, containsPair('title', 'Read  0/8'));
      expect(done, {
        'title': 'Read',
        'route': '/habits/$read',
        'done': true,
      }, reason: 'those that are done stay');
      expect(jsonEncode(habits), isNot(contains('Call Mum')));
    });

    test('comes back after it was removed and added again', () async {
      final v = TestVault();
      await v.tasks.save(TaskDraft(title: 'Call Mum', dueDay: v.today));
      final folder = Directory.systemTemp.createTempSync('vaelo_widget');
      addTearDown(() => folder.deleteSync(recursive: true));
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(v.db),
          clockProvider.overrideWithValue(() => v.now),
          appFolderProvider.overrideWithValue(() async => folder),
        ],
      );
      addTearDown(container.dispose);
      container.listen(snapshotProvider, (_, _) {});
      while (!container.read(snapshotProvider).hasValue) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      final marker = File('${folder.path}/${HomeWidget.markerName}')..createSync();
      final file = File('${folder.path}/${HomeWidget.fileName}');
      final widget = container.read(homeWidgetProvider);
      await widget.run();
      expect(file.readAsStringSync(), contains('Call Mum'));
      file.deleteSync();
      marker
        ..deleteSync()
        ..createSync();
      await widget.run();
      expect(file.existsSync(), isTrue);
    });

    test('names nothing while the app is locked or hides its titles', () async {
      final v = TestVault();
      await v.tasks.save(TaskDraft(title: 'Secret', dueDay: v.today));
      await v.events.save(
        EventDraft(title: 'Secret', startDay: v.today, endDay: v.today, hue: Hue.sky),
      );
      await v.finance.setBudget(categoryId: null, amount: 777000);
      expect(jsonEncode(await describe(v)), allOf(contains('Secret'), contains('777')));
      for (final setting in [Setting.appLock, Setting.hideTitles]) {
        final content = jsonEncode(await describe(v, AppSettings().having(setting, true)));
        expect(content, isNot(anyOf(contains('Secret'), contains('777'))));
        expect(content, contains(english.widgetOpenCount(2)));
        expect(content, contains(english.notifyHidden));
      }
    });

    test('lists what comes next in the calendar', () async {
      final v = TestVault();
      Future<void> event(String title, int from, {int? until, int? at}) => v.events.save(
        EventDraft(
          title: title,
          startDay: v.today.addDays(from),
          endDay: v.today.addDays(until ?? from),
          startMinutes: at,
          endMinutes: at == null ? null : at + 30,
          hue: Hue.sky,
        ),
      );
      await event('Dentist', 1, at: 570);
      await event('Trip', -1, until: 2);
      await event('Dinner', 0, at: 1200);
      final now = (await part(v, 'events'))['items'] as List;
      expect(now.map((i) => ((i as Map)['time'], i['title'])), [
        (english.dayToday, 'Trip'),
        ('20:00', 'Dinner'),
        ('${english.dayTomorrow} 09:30', 'Dentist'),
      ]);
      expect((now.last as Map)['route'], '/calendar?day=${v.today.addDays(1).iso}');
      final later = (await part(v, 'events', offset: 1))['items'] as List;
      expect(later.map((i) => ((i as Map)['time'], i['title'])), [
        (english.dayToday, 'Trip'),
        ('09:30', 'Dentist'),
      ]);
    });

    test('tells how much of a budget is left', () async {
      final v = TestVault();
      await v.finance.setBudget(categoryId: null, amount: 100000);
      await v.finance.saveEntry(
        LedgerDraft(kind: EntryKind.expense, amount: 65000, day: v.today),
      );
      final [calm] = (await part(v, 'budget'))['items'] as List;
      expect(calm, {
        'title': english.financeOverallBudget,
        'time': english.financeBudgetLeft(formats.money(35000)),
        'used': 65,
        'route': '/finance/budgets',
      });
      await v.finance.saveEntry(
        LedgerDraft(kind: EntryKind.expense, amount: 50000, day: v.today),
      );
      final [over] = (await part(v, 'budget'))['items'] as List;
      expect(over, containsPair('time', english.financeBudgetOver(formats.money(15000))));
      expect(over, allOf(containsPair('used', 100), containsPair('late', true)));
    });

    test('wears the colors of the app', () async {
      final v = TestVault();
      Future<(Map<String, dynamic>, Map<String, dynamic>)> look(AppSettings settings) async {
        final {'light': Map<String, dynamic> light, 'dark': Map<String, dynamic> dark} =
            (await describe(v, settings))['look'] as Map<String, dynamic>;
        return (light, dark);
      }

      final usual = AppSettings();
      final (light, dark) = await look(usual);
      expect(light['surface'], isNot(dark['surface']), reason: 'as the phone is');
      final (day, night) = await look(usual.having(Setting.theme, ThemeChoice.dark));
      expect(day, night, reason: 'the app is always dark');
      expect(day, dark);
      final (_, black) = await look(usual.having(Setting.pureBlack, true));
      expect(black['surface'], 0xFF000000);
      final (green, _) = await look(usual.having(Setting.aura, Aura.values.last));
      expect(green['accent'], isNot(light['accent']));
    });
  });
}
