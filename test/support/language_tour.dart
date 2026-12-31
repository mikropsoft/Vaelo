import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/vault_rescue.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/icons/v_icons.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/system_bridge.dart';
import 'package:vaelo/core/theme/theme.dart';
import 'package:vaelo/core/utils/error_log.dart';
import 'package:vaelo/core/widgets/buttons.dart';
import 'package:vaelo/core/widgets/form.dart';
import 'package:vaelo/core/widgets/order_sheet.dart';
import 'package:vaelo/core/widgets/overlays.dart';
import 'package:vaelo/core/widgets/photos.dart';
import 'package:vaelo/core/widgets/pickers.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/calendar/presentation/event_editor.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/categories/presentation/category_field.dart';
import 'package:vaelo/features/dashboard/presentation/create_sheet.dart';
import 'package:vaelo/features/dashboard/presentation/customize_sheet.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/presentation/account_editor.dart';
import 'package:vaelo/features/finance/presentation/category_rules_sheet.dart';
import 'package:vaelo/features/finance/presentation/entry_editor.dart';
import 'package:vaelo/features/finance/presentation/statement_sheet.dart';
import 'package:vaelo/features/finance/presentation/subscription_editor.dart';
import 'package:vaelo/features/finance/presentation/transfer_editor.dart';
import 'package:vaelo/features/focus/presentation/focus_plan_sheet.dart';
import 'package:vaelo/features/focus/presentation/session_editor.dart';
import 'package:vaelo/features/goals/presentation/goal_editor.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/habits/presentation/habit_count_sheet.dart';
import 'package:vaelo/features/habits/presentation/habit_editor.dart';
import 'package:vaelo/features/journal/presentation/journal_questions_sheet.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/settings/presentation/password_sheet.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/presentation/quick_task_field.dart';
import 'package:vaelo/features/tasks/presentation/recurrence_sheet.dart';
import 'package:vaelo/features/tasks/presentation/task_editor.dart';

import 'app_harness.dart';
import 'layout_audit.dart';

/// Walks through the whole app in every language, on the smallest phone with
/// the largest text and once more on a common phone. Nothing may overflow, and
/// no text of the interface may be cut, broken inside a word or tiny.
///
/// The languages are spread over [parts] files so that they run side by side.
void tourLanguages(int part, {int parts = 10}) {
  setUpAll(() async {
    await loadFonts();
    await loadScriptFonts();
  });

  final codes = [for (final l in AppLocalizations.supportedLocales) localeCodeOf(l)];
  for (var i = part; i < codes.length; i += parts) {
    final code = codes[i];
    testWidgets('$code fits a small phone with large text', (tester) async {
      final tour = _Tour(tester, code, size: const Size(320, 640), textScale: 1.3);
      await tour.run(() async {
        await tour.start(samples: true);
        await tour.pages(allRoutes);
        await tour.sheets();
        await tour.answers();
        await tour.locked();
        await tour.app.stop();
        await tour.start();
        await tour.pages(_canBeEmpty);
        await tour.app.stop();
        await tour.start(onboarded: false);
        await tour.welcome();
        await tour.app.stop();
      });
    });
    for (final (name, scale) in [('', 1.0), (' with the largest text', 2.0)]) {
      testWidgets('$code fits a common phone$name', (tester) async {
        final tour = _Tour(tester, code, size: const Size(360, 740), textScale: scale);
        await tour.run(() async {
          await tour.start(samples: true);
          await tour.pages(allRoutes);
          if (scale > 1) {
            await tour.sheets();
            await tour.answers();
            await tour.locked();
          }
          await tour.app.stop();
        });
      });
    }
  }
}

const _canBeEmpty = [
  '/',
  '/tasks',
  '/habits',
  '/habits/archive',
  '/spaces',
  '/goals',
  '/notes',
  '/finance', //
  '/finance/history',
  '/finance/budgets',
  '/finance/subscriptions',
  '/finance/accounts',
  '/calendar', '/focus',
  '/focus/history',
  '/journal',
  '/review',
  '/achievements',
  '/timeline',
  '/statistics',
];

/// The smallest picture there is.
const _dot =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';

class _Tour {
  _Tour(this.tester, this.code, {required this.size, required this.textScale});

  final WidgetTester tester;
  final String code;
  final Size size;
  final double textScale;

  late AppHarness app;
  late final _arb =
      jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync()) as Map<String, Object?>;

  /// The titles, names and notes of the sample data in this language.
  late final _typed = [
    for (final MapEntry(:key, :value) in _arb.entries)
      if (key.startsWith('sample') && value is String) ...value.split('\n'),
  ].where((text) => text.length > 1).toList();

  final _problems = <String>{};
  final _told = <(LayoutFlaw, String)>{};
  String _place = '';

  Future<void> run(Future<void> Function() visit) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final onError = FlutterError.onError;
    FlutterError.onError = (details) =>
        _problems.add('$_place: ${details.toString().split('\n').take(14).join(' | ')}');
    try {
      await visit();
    } finally {
      FlutterError.onError = onError;
    }
    expect(_problems.join('\n'), isEmpty);
  }

  Future<void> start({bool samples = false, bool onboarded = true}) async {
    app = await AppHarness.start(
      tester,
      now: DateTime(2026, 7, 22, 14, 20),
      samples: samples,
      size: size,
      padding: const EdgeInsets.only(top: 28, bottom: 20),
      settings: AppSettings()
          .having(Setting.onboarded, onboarded)
          .having(Setting.displayName, 'Alex')
          .having(Setting.localeCode, code),
    );
    app.breath = Duration.zero;
  }

  Future<void> pages(List<String> routes) async {
    for (final route in routes) {
      _place = route;
      await app.go(route);
      await _read(find.byType(CustomScrollView).hitTestable());
    }
  }

  Future<void> sheets() async {
    await app.go('/');
    final data = app.container.read(snapshotProvider).value!;
    final day = data.today;
    final sheets = <String, Future<Object?> Function(BuildContext)>{
      'create': showCreateSheet,
      'customize': showCustomizeSheet,
      'new task': showTaskEditor,
      'task': (context) => showTaskEditor(context, draft: TaskDraft.of(data.tasks.first)),
      'repeat': (context) => pickRecurrence(
        context,
        initial: const Recurrence(unit: RecurrenceUnit.weekly, interval: 2, weekdays: {1, 3}),
        day: day,
      ),
      'new habit': showHabitEditor,
      for (final habit in data.habits.take(4))
        'habit ${habit.id}': (context) => showHabitEditor(context, habit: habit),
      'new goal': showGoalEditor,
      for (final goal in data.goals.take(3))
        'goal ${goal.id}': (context) => showGoalEditor(context, item: goal),
      'entry': showEntryEditor,
      'income': (context) => showEntryEditor(context, kind: EntryKind.income),
      'subscription': showSubscriptionEditor,
      'account': showAccountEditor,
      'debt': (context) => showAccountEditor(context, account: data.accounts.first),
      'transfer': showTransferEditor,
      'transfer again': (context) =>
          showTransferEditor(context, transfer: data.transfers.first),
      'event': (context) => showEventEditor(context, day: day),
      'habit order': (context) => showOrderSheet<Habit>(
        context,
        items: data.habits,
        look: (context, habit) => (
          icon: VIcon.parse(habit.icon),
          color: context.colors.hueInk(habit.hue),
          label: habit.name,
        ),
        onOrder: (_) {},
      ),
      'habit count': (context) =>
          showHabitCount(context, habitId: data.habits.first.id, day: day),
      'new password': choosePassword,
      'password': askPassword,
      'rescue': (context) => Navigator.of(
        context,
        rootNavigator: true,
      ).push(PageRouteBuilder<Object>(pageBuilder: (_, _, _) => const VaultRescue())),
      'category': (context) => showCategoryEditor(context, module: CategoryModule.expense),
      'focus plan': showFocusPlan,
      'focus session': showSessionEditor,
      'quick task': showQuickTask,
      'category rules': showCategoryRules,
      'journal questions': (context) =>
          showVSheet<void>(context, builder: (_) => const JournalQuestionsSheet()),
      'day': (context) => pickDay(context, today: day, initial: day),
      'time': (context) => pickTime(context, initial: 545),
      for (final MapEntry(:key, :value) in _arb.entries)
        if (key.endsWith('DeleteTitle') && _arb[key.replaceAll('Title', 'Message')] is String)
          key: (context) => confirmAction(
            context,
            title: '$value',
            message: '${_arb[key.replaceAll('Title', 'Message')]}',
            confirmLabel: context.l10n.commonDelete,
          ),
    };
    NavigatorState navigator() => tester.state(find.byType(Navigator).first);
    for (final MapEntry(key: name, value: open) in sheets.entries) {
      _place = name;
      unawaited(open(tester.element(find.byType(CustomScrollView).first)));
      await app.settle(6);
      expect(navigator().canPop(), isTrue, reason: '$name did not open');
      await _read(_sheet);
      if (_hasChoices(name)) await app.tryChoices(find.byType(VSheet), look: _look);
      navigator().popUntil((route) => route.settings is Page);
      await app.settle(4);
    }
    _place = 'filter';
    await app.go('/tasks');
    await app.tap(
      find.byWidgetPredicate((w) => w is IconOrb && w.icon == VIcon.filter).hitTestable(),
    );
    await _read(_sheet);
  }

  /// The editors that show other fields for other choices.
  bool _hasChoices(String sheet) =>
      const {'new habit', 'new goal', 'repeat', 'subscription', 'income'}.contains(sheet);

  /// Questions with several answers, and what the search finds.
  Future<void> answers() async {
    final l10n = lookupAppLocalizations(parseLocale(code));
    final habit = app.container.read(snapshotProvider).value!.habits.first;
    _place = 'pause';
    await app.go('/habits/${habit.id}');
    await app.scrollTo(find.text(l10n.subsPause));
    await app.tap(find.text(l10n.subsPause));
    _look();
    await app.tap(find.text(l10n.habitsPauseOpen));
    await app.go('/habits');
    _look();

    _place = 'repeating event';
    final events = app.container.read(eventRepositoryProvider);
    final today = app.container.read(todayProvider);
    await tester.runAsync(
      () => events.save(
        EventDraft(
          title: _typed.first,
          startDay: today,
          endDay: today,
          hue: Hue.sky,
          recurrence: const Recurrence(unit: RecurrenceUnit.daily),
        ),
      ),
    );
    await app.settle();
    await app.go('/');
    final event = app.container
        .read(eventsProvider)
        .value!
        .firstWhere((event) => event.recurrence != null);
    unawaited(
      showEventEditor(
        tester.element(find.byType(CustomScrollView).first),
        date: EventDate(event, today),
      ),
    );
    await app.settle(6);
    _look();
    await app.tap(find.bySemanticsLabel(l10n.commonDelete));
    _look();

    _place = 'selected tasks';
    await app.go('/tasks');
    await app.tap(find.bySemanticsLabel(l10n.tasksSelect));
    await app.tap(find.bySemanticsLabel(l10n.tasksSelectAll));
    _look();

    _place = 'shared text';
    await app.go('/');
    app.system.onShare!(SharedText(_typed.first));
    await app.settle(6);
    _look();

    _place = 'automatic backup';
    FlutterSecureStorage.setMockInitialValues({});
    app.folders.next = (folder: 'content://copies', name: 'Documents');
    await app.go('/settings/data');
    await app.scrollTo(find.text(l10n.autoBackup));
    await app.tap(find.text(l10n.autoBackup));
    await app.tap(find.text(l10n.dataBackupWithout));
    await _read(find.byType(CustomScrollView).hitTestable());
    await app.go('/settings/data');
    await app.scrollTo(find.text(l10n.autoBackup));
    await app.tap(find.text(l10n.autoBackup));
    _look();

    _place = 'parts of a backup';
    final backup = await tester.runAsync(app.container.read(backupServiceProvider).export);
    app.files.next = backup!.bytes;
    await app.go('/settings/data');
    await app.scrollTo(find.text(l10n.dataRestore));
    await app.tap(find.text(l10n.dataRestore));
    await app.settle(6);
    await _read(_sheet);
    await app.tap(find.text(l10n.moduleFocus).last);
    await app.tap(find.text(l10n.commonDone).last);
    _look();

    _place = 'calendar file';
    app.files.next = utf8.encode(
      'BEGIN:VCALENDAR\r\nBEGIN:VEVENT\r\nUID:1\r\nDTSTART;VALUE=DATE:20260801\r\n'
      'RRULE:FREQ=MONTHLY;BYDAY=2TU\r\nSUMMARY:Alex\r\nEND:VEVENT\r\nEND:VCALENDAR\r\n',
    );
    await app.go('/settings/data');
    await app.scrollTo(find.text(l10n.calendarFileImport));
    await app.tap(find.text(l10n.calendarFileImport));
    _look();
    await app.tap(find.text(l10n.commonAdd).last);
    _look();

    _place = 'bank statement';
    // The third of April or the fourth of March: only the user can tell.
    app.files.next = utf8.encode(
      'Date;Payee;In;Out\n03/04/2026;REWE;;12.40\n05/04/2026;ACME;90;',
    );
    await app.go('/finance/history');
    await app.tap(find.bySemanticsLabel(l10n.statementImport));
    await _read(
      find.descendant(
        of: find.byType(StatementSheet),
        matching: find.byType(SingleChildScrollView).hitTestable(),
      ),
    );

    _place = 'photos';
    app.photos.next = [
      (content: base64Decode(_dot), width: 1, height: 1),
      (content: base64Decode(_dot), width: 1, height: 1),
    ];
    await app.go('/notes/new');
    await app.tap(find.bySemanticsLabel(l10n.notesPhotosAdd));
    _look();
    await app.tap(find.byType(PhotoView).first);
    _look();

    _place = 'several reminders';
    await app.go('/');
    unawaited(
      showTaskEditor(
        tester.element(find.byType(CustomScrollView).first),
        draft: TaskDraft(title: _typed.first, dueDay: today, dueMinutes: 1200),
      ),
    );
    await app.settle(6);
    await app.tap(find.text(l10n.reminderField).last);
    _look();

    _place = 'tag';
    await app.go('/categories/tags');
    final twin = tester.widget<FormRow>(find.byType(FormRow).at(1)).label;
    await app.tap(find.byType(FormRow).first);
    await tester.enterText(find.byType(EditableText).last, twin);
    await app.settle();
    _look();

    _place = 'parts of a payment';
    await app.go('/finance');
    unawaited(showEntryEditor(tester.element(find.byType(CustomScrollView).first)));
    await app.settle(6);
    await tester.enterText(find.byType(EditableText).hitTestable().first, '12');
    await app.settle();
    await app.tap(find.text(l10n.entryPartAdd));
    _look();

    _place = 'own question';
    await app.go('/journal');
    unawaited(
      showVSheet<void>(
        tester.element(find.byType(CustomScrollView).first),
        builder: (_) => const JournalQuestionsSheet(),
      ),
    );
    await app.settle(6);
    await app.tap(find.text(l10n.journalQuestionNew));
    _look();

    for (final note in const [1, 3]) {
      _place = 'note $note';
      await app.go('/notes/$note');
      await app.tap(
        find.byWidgetPredicate((w) => w is IconOrb && w.icon == VIcon.more).hitTestable(),
      );
      await _read(_sheet);
    }

    _place = 'errors';
    errorLog.add(StateError('No element'), null, during: 'starting');
    await app.go('/settings/errors');
    await _read(find.byType(CustomScrollView).hitTestable());
    errorLog.clear();

    _place = 'search';
    await app.go('/search');
    await tester.enterText(find.byType(EditableText).hitTestable().first, _typed.first);
    await app.settle();
    await _read(find.byType(CustomScrollView).hitTestable());
  }

  Future<void> locked() async {
    _place = 'locked';
    final settings = app.container.read(settingsProvider);
    await tester.runAsync(
      () => app.container
          .read(settingsRepositoryProvider)
          .save(settings.having(Setting.appLock, true)),
    );
    await app.settle();
    await app.go('/settings');
    await _read(find.byType(CustomScrollView).hitTestable());
    app.system.answer = UnlockResult.cancelled;
    await app.restart();
    expect(find.text(lookupAppLocalizations(parseLocale(code)).lockTitle), findsOneWidget);
    _look();
  }

  Future<void> welcome() async {
    for (var step = 0; step < 3; step++) {
      _place = 'welcome $step';
      await _read(find.byType(SingleChildScrollView).hitTestable());
      if (step < 2) await app.tap(find.byType(VButton).last);
    }
  }

  Finder get _sheet => find.descendant(
    of: find.byType(VSheet),
    matching: find.byType(SingleChildScrollView).hitTestable(),
  );

  /// Looks at what is on the screen, then scrolls on to the end.
  Future<void> _read(Finder page) async {
    _look();
    while (page.evaluate().isNotEmpty && _scrollsOn(page.last)) {
      await tester.drag(page.last, const Offset(0, -500));
      await app.settle(3);
      _look();
    }
  }

  bool _scrollsOn(Finder page) =>
      tester
          .state<ScrollableState>(
            find.descendant(of: page, matching: find.byType(Scrollable)).first,
          )
          .position
          .extentAfter >
      1;

  void _look() {
    for (final (:flaw, :text, :detail) in auditTexts(tester)) {
      // What people type may be cut in a list; its own page shows all of it.
      if (_typed.any(text.contains)) continue;
      // Pages below the front one are still there and would be told again.
      if (!_told.add((flaw, text))) continue;
      _problems.add('$_place: ${flaw.name} "$text" ($detail)');
    }
  }
}
