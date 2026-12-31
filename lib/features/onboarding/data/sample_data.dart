import 'dart:math';

import '../../../core/database/app_database.dart';
import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/money.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/l10n/l10n.dart';
import '../../achievements/data/drift_experience_repository.dart';
import '../../achievements/domain/achievement.dart';
import '../../achievements/domain/metrics.dart';
import '../../calendar/data/drift_event_repository.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../categories/domain/category.dart';
import '../../finance/data/drift_finance_repository.dart';
import '../../finance/domain/account.dart';
import '../../finance/domain/finance.dart';
import '../../focus/data/drift_focus_repository.dart';
import '../../focus/domain/focus.dart';
import '../../goals/data/drift_goal_repository.dart';
import '../../goals/domain/goal.dart';
import '../../habits/data/drift_habit_repository.dart';
import '../../habits/domain/habit.dart';
import '../../habits/domain/habit_math.dart';
import '../../journal/data/drift_journal_repository.dart';
import '../../journal/domain/journal.dart';
import '../../notes/data/drift_note_repository.dart';
import '../../notes/domain/note.dart';
import '../../notes/domain/rich_document.dart';
import '../../review/data/drift_review_repository.dart';
import '../../tasks/data/drift_task_repository.dart';
import '../../tasks/domain/task.dart';
import 'sample_store.dart';

/// Fills an empty database with eight believable weeks.
///
/// It lives those weeks through the same repositories the app uses, only with
/// a clock that starts in the past. Streaks, statistics, XP and badges are
/// therefore earned, not written in.
class SampleData {
  SampleData(this._db, this._l10n, DateTime now, {this._currency = 'USD'})
    : _today = Day.of(now),
      _end = now {
    _now = now;
  }

  static const days = 56;

  /// How much bigger the numbers on price tags are than in dollars or euros.
  static const _priceLevel = {
    'TRY': 20, 'JPY': 110, 'CNY': 4, 'INR': 25, 'SEK': 10, 'NOK': 10, //
    'DKK': 7, 'PLN': 3, 'CZK': 15, 'HUF': 250, 'RON': 3, 'BRL': 3, 'MXN': 10,
    'KRW': 1000, 'SAR': 3, 'AED': 3, 'EGP': 15, 'ZAR': 8, 'UAH': 15, 'RUB': 40,
    'IDR': 5000, 'VND': 8000, 'TWD': 20, 'HKD': 7, 'ALL': 60, 'AMD': 250,
    'ARS': 900, 'BDT': 50, 'BHD': 0.3, 'BOB': 4, 'BYN': 2, 'CLP': 700,
    'COP': 2500, 'CRC': 400, 'DOP': 35, 'DZD': 60, 'GEL': 2, 'GHS': 8,
    'GTQ': 5, 'ILS': 4, 'IQD': 800, 'ISK': 150, 'JOD': 0.6, 'KES': 70,
    'KWD': 0.3, 'KZT': 300, 'LBP': 50000, 'LKR': 150, 'LYD': 3, 'MAD': 6,
    'MDL': 12, 'MKD': 35, 'MYR': 3, 'NGN': 700, 'NPR': 60, 'OMR': 0.3,
    'PEN': 3, 'PHP': 30, 'PKR': 120, 'PYG': 5000, 'QAR': 3, 'RSD': 70,
    'THB': 20, 'TND': 2, 'UYU': 35, 'UZS': 6000,
  };

  final AppDatabase _db;
  final AppLocalizations _l10n;
  final Day _today;
  final DateTime _end;
  final String _currency;
  late final num _level = _priceLevel[_currency] ?? 1;
  final _random = Random(11);
  late DateTime _now;

  late final _tasks = DriftTaskRepository(_db, _clock);
  late final _habits = DriftHabitRepository(_db, _clock);
  late final _goals = DriftGoalRepository(_db, _clock);
  late final _notes = DriftNoteRepository(_db, _clock);
  late final _finance = DriftFinanceRepository(_db, _clock);
  late final _events = DriftEventRepository(_db, _clock);
  late final _focus = DriftFocusRepository(_db, _clock);
  late final _journal = DriftJournalRepository(_db, _clock);
  late final _reviews = DriftReviewRepository(_db, _clock);
  late final _experience = DriftExperienceRepository(_db, _clock);
  final _categories = <(CategoryModule, String), int>{};

  DateTime _clock() => _now;

  /// Moves the clock, but never past the real present.
  void _goTo(Day day, int minutes) {
    final moment = day.at(minutes);
    _now = moment.isAfter(_end) ? _end : moment;
  }

  bool _chance(double p) => _random.nextDouble() < p;
  T _pick<T>(List<T> from) => from[_random.nextInt(from.length)];
  int? _category(CategoryModule module, String key) => _categories[(module, key)];

  /// A price in cents as a believable amount in the currency.
  int _priced(int cents) {
    final amount = cents * amountUnit ~/ 100;
    final step = switch (_level) {
      1 => 1,
      < 1 => amountUnit ~/ 20,
      < 100 => amountUnit,
      < 1000 => 10 * amountUnit,
      _ => 100 * amountUnit,
    };
    return (amount * _level / step).round() * step;
  }

  Future<void> load() => _db.transaction(() async {
    for (final category in await _db.select(_db.categories).get()) {
      if (category.presetKey case final key?) {
        _categories[(category.module, key)] = category.id;
      }
    }
    final first = _today.addDays(1 - days);
    _goTo(first, 7 * 60);
    final habits = await _createHabits(first);
    final goals = await _createGoals(first);
    await _createAccounts();
    await _createSubscriptions(first);

    for (var day = first; !day.isAfter(_today); day = day.addDays(1)) {
      await _liveDay(day, habits, goals);
      if (day.weekday == DateTime.sunday) await _earnBadges(day);
    }
    await _createOpenTasks(goals.portfolio);
    await _createEvents();
    await _createNotes();
    await _createBudgets();
    await _earnBadges(_today);
    _now = _end;
    await SampleStore(_db).markAll();
  });

  Future<List<int>> _createHabits(Day first) async {
    Future<int> add(
      String name,
      Hue hue,
      String icon,
      String category, {
      HabitSchedule schedule = const HabitSchedule.daily(),
      int target = 1,
    }) => _habits.save(
      HabitDraft(
        name: name,
        hue: hue,
        icon: icon,
        categoryId: _category(CategoryModule.habit, category),
        schedule: schedule,
        targetCount: target,
        startDay: first,
      ),
    );
    return [
      await add(_l10n.sampleHabitWalk, Hue.leaf, 'leaf', 'movement'),
      await add(_l10n.sampleHabitRead, Hue.sky, 'book', 'growth'),
      await add(_l10n.sampleHabitWater, Hue.tide, 'drop', 'health', target: 6),
      await add(
        _l10n.sampleHabitStrength,
        Hue.dawn,
        'dumbbell',
        'movement',
        schedule: const HabitSchedule.onWeekdays({1, 3, 5}),
      ),
      await add(
        _l10n.sampleHabitMeditate,
        Hue.iris,
        'spark',
        'mind',
        schedule: const HabitSchedule.timesPerWeek(4),
      ),
      await add(_l10n.sampleHabitPlan, Hue.gold, 'moon', 'mind'),
    ];
  }

  Future<
    ({
      int run,
      int portfolio,
      int trip,
      int photo,
      List<int> portfolioSteps,
      List<int> photoSteps,
    })
  >
  _createGoals(Day first) async {
    final run = await _goals.save(
      GoalDraft(
        title: _l10n.sampleGoalRun,
        description: _l10n.sampleGoalRunInfo,
        tracking: GoalTracking.value,
        categoryId: _category(CategoryModule.goal, 'wellbeing'),
        hue: Hue.leaf,
        startDay: first,
        endDay: _today.addDays(19),
        targetValue: 10,
        unit: _l10n.sampleGoalRunUnit,
      ),
    );
    final portfolio = await _goals.save(
      GoalDraft(
        title: _l10n.sampleGoalPortfolio,
        description: _l10n.sampleGoalPortfolioInfo,
        categoryId: _category(CategoryModule.goal, 'career'),
        hue: Hue.dawn,
        startDay: first.addDays(6),
        endDay: _today.addDays(33),
        milestones: [
          MilestoneDraft(title: _l10n.sampleGoalPortfolioStep1),
          MilestoneDraft(title: _l10n.sampleGoalPortfolioStep2),
          MilestoneDraft(title: _l10n.sampleGoalPortfolioStep3),
          MilestoneDraft(title: _l10n.sampleGoalPortfolioStep4, dueDay: _today.addDays(16)),
          MilestoneDraft(title: _l10n.sampleGoalPortfolioStep5, dueDay: _today.addDays(33)),
        ],
      ),
    );
    final trip = await _goals.save(
      GoalDraft(
        title: _l10n.sampleGoalTrip,
        description: _l10n.sampleGoalTripInfo,
        horizon: GoalHorizon.long,
        tracking: GoalTracking.value,
        categoryId: _category(CategoryModule.goal, 'finances'),
        hue: Hue.sky,
        startDay: first,
        endDay: _today.addDays(148),
        targetValue: 3200.0 * _level,
        unit: _currency,
      ),
    );
    final photo = await _goals.save(
      GoalDraft(
        title: _l10n.sampleGoalPhoto,
        categoryId: _category(CategoryModule.goal, 'learning'),
        hue: Hue.iris,
        startDay: first,
        endDay: _today.addDays(-9),
        milestones: [
          MilestoneDraft(title: _l10n.sampleGoalPhotoStep1),
          MilestoneDraft(title: _l10n.sampleGoalPhotoStep2),
          MilestoneDraft(title: _l10n.sampleGoalPhotoStep3),
        ],
      ),
    );
    Future<List<int>> steps(int goal) async => [
      for (final row in await (_db.select(
        _db.milestones,
      )..where((m) => m.goalId.equals(goal))).get())
        row.id,
    ];
    return (
      run: run,
      portfolio: portfolio,
      trip: trip,
      photo: photo,
      portfolioSteps: await steps(portfolio),
      photoSteps: await steps(photo),
    );
  }

  late final int _bank;
  late final int _cash;
  late final int _savings;

  Future<void> _createAccounts() async {
    Future<int> add(String name, Hue hue, String icon, int opening) => _finance.saveAccount(
      AccountDraft(name: name, hue: hue, icon: icon, openingBalance: _priced(opening)),
    );
    _bank = await add(_l10n.sampleAccountBank, Hue.tide, 'bank', 184000);
    _cash = await add(_l10n.sampleAccountCash, Hue.leaf, 'wallet', 9000);
    _savings = await add(_l10n.sampleAccountSavings, Hue.gold, 'star', 210000);
  }

  Future<void> _createSubscriptions(Day first) async {
    Future<void> add(String name, int amount, BillingCycle cycle, Hue hue, Day start) =>
        _finance.saveSubscription(
          SubscriptionDraft(
            name: name,
            amount: _priced(amount),
            cycle: cycle,
            categoryId: _category(CategoryModule.expense, 'subscriptions'),
            hue: hue,
            startDay: start,
            reminderDays: 1,
            accountId: _bank,
          ),
        );
    await add(_l10n.sampleSubMusic, 1099, BillingCycle.monthly, Hue.leaf, _today.addDays(-59));
    await add(_l10n.sampleSubCloud, 299, BillingCycle.monthly, Hue.sky, _today.addDays(-48));
    await add(_l10n.sampleSubGym, 3490, BillingCycle.monthly, Hue.dawn, _today.addDays(-53));
    await add(
      _l10n.sampleSubMagazine,
      5900,
      BillingCycle.yearly,
      Hue.iris,
      _today.addDays(-20),
    );
  }

  Future<void> _liveDay(
    Day day,
    List<int> habits,
    ({
      int run,
      int portfolio,
      int trip,
      int photo,
      List<int> portfolioSteps,
      List<int> photoSteps,
    })
    goals,
  ) async {
    final ago = _today.difference(day);
    final isToday = ago == 0;
    _goTo(day, 7 * 60 + _random.nextInt(40));
    await _finance.bookDueRenewals();

    // Habits: walking has been kept up for weeks, the others are human.
    final [walk, read, water, strength, meditate, plan] = habits;
    if (ago < 24 || _chance(0.7)) await _habits.setCount(walk, day, 1);
    if (!isToday && (ago < 9 || _chance(0.72))) await _habits.setCount(read, day, 1);
    await _habits.setCount(water, day, isToday ? 3 : (_chance(0.74) ? 6 : 4));
    if ({1, 3, 5}.contains(day.weekday) && !isToday && _chance(0.84)) {
      await _habits.setCount(strength, day, 1);
    }
    if (day.weekday.isOdd && _chance(isToday ? 1 : 0.9)) {
      await _habits.setCount(meditate, day, 1);
    }
    if (!isToday && _chance(0.68)) await _habits.setCount(plan, day, 1);

    if (!isToday) await _finishTasks(day);
    await _focusFor(day, goals.portfolio, isToday: isToday);
    await _spend(day);

    if (ago == 37) await _goals.setMilestoneDone(goals.portfolioSteps[0], done: true);
    if (ago == 18) await _goals.setMilestoneDone(goals.portfolioSteps[1], done: true);
    if (ago == 4) await _goals.setMilestoneDone(goals.portfolioSteps[2], done: true);
    if (ago == 44) await _goals.setMilestoneDone(goals.photoSteps[0], done: true);
    if (ago == 25) await _goals.setMilestoneDone(goals.photoSteps[1], done: true);
    if (ago == 11) {
      await _goals.setMilestoneDone(goals.photoSteps[2], done: true);
      await _goals.setCompleted(goals.photo, completed: true);
    }
    final progress = 1 - ago / days;
    if (day.weekday == DateTime.saturday || ago == 2) {
      await _goals.setValue(goals.run, (3 + 5 * progress).roundToDouble());
    }
    if (day.day == 2 || ago == 6) {
      final saved = ((700 + 1300 * progress) / 50).round() * 50;
      await _goals.setValue(goals.trip, saved.toDouble() * _level);
    }

    if (!isToday && _chance(0.86)) await _writeJournal(day);
    if (day.weekday == DateTime.sunday && !isToday) {
      _goTo(day, 20 * 60);
      final even = ago ~/ 7 % 2 == 0;
      await _reviews.saveReview(
        weekStart: day.startOfWeek(),
        wins: even ? _l10n.sampleWin1 : _l10n.sampleWin2,
        lessons: even ? _l10n.sampleLesson1 : _l10n.sampleLesson2,
      );
    }
    if (day == _today.startOfWeek()) {
      for (final title in [
        _l10n.sampleIntention1,
        _l10n.sampleIntention2,
        _l10n.sampleIntention3,
      ]) {
        await _reviews.addIntention(day, title);
      }
    }
  }

  late final _pastTitles = [
    _l10n.samplePast1,
    _l10n.samplePast2,
    _l10n.samplePast3,
    _l10n.samplePast4, //
    _l10n.samplePast5, _l10n.samplePast6, _l10n.samplePast7, _l10n.samplePast8,
    _l10n.samplePast9,
    _l10n.samplePast10,
    _l10n.samplePast11,
    _l10n.samplePast12,
    _l10n.samplePast13,
    _l10n.samplePast14,
    _l10n.samplePast15,
    _l10n.samplePast16,
  ];
  int _nextPast = 0;

  Future<void> _finishTasks(Day day) async {
    final weekend = day.weekday >= DateTime.saturday;
    final count = weekend ? _random.nextInt(3) : 1 + _random.nextInt(4);
    for (var i = 0; i < count; i++) {
      final index = _nextPast++ % _pastTitles.length;
      _goTo(day, 8 * 60 + 15);
      final id = await _tasks.save(
        TaskDraft(
          title: _pastTitles[index],
          priority: _pick(const [
            TaskPriority.none,
            TaskPriority.low,
            TaskPriority.medium,
            TaskPriority.medium,
            TaskPriority.high,
          ]),
          categoryId: _category(
            CategoryModule.task,
            const ['work', 'home', 'home', 'personal'][index % 4],
          ),
          dueDay: day,
        ),
      );
      if (_chance(0.1)) {
        await _tasks.reschedule([id], day.addDays(1));
        _goTo(day.addDays(1), 11 * 60);
      } else {
        _goTo(day, 9 * 60 + 40 + i * 130 + _random.nextInt(60));
      }
      await _tasks.setDone(id, done: true);
    }
  }

  Future<void> _focusFor(Day day, int goal, {required bool isToday}) async {
    final weekend = day.weekday >= DateTime.saturday;
    if (!isToday && _chance(weekend ? 0.55 : 0.12)) return;
    final rounds = isToday ? 2 : (weekend ? 1 : 1 + _random.nextInt(5));
    for (var i = 0; i < rounds; i++) {
      final start = day.at(9 * 60 + i * 35);
      final cut = !isToday && _chance(0.1);
      final end = start.add(Duration(minutes: cut ? 14 : 25));
      if (end.isAfter(_end)) return;
      _now = end;
      await _focus.saveActive(
        ActiveFocus(
          phase: FocusPhase.focus,
          round: 1,
          plannedSeconds: 25 * 60,
          startedAt: start,
          accumulatedMs: 0,
          resumedAt: start,
          taskId: null,
        ),
      );
      await _focus.finishActive(end);
    }
  }

  Future<void> _spend(Day day) async {
    Future<void> add(
      String text,
      int amount,
      String category, {
      EntryKind kind = EntryKind.expense,
      bool starred = false,
      bool cash = false,
    }) => _finance.saveEntry(
      LedgerDraft(
        kind: kind,
        amount: _priced(amount),
        categoryId: _category(
          kind == EntryKind.income ? CategoryModule.income : CategoryModule.expense,
          category,
        ),
        description: text,
        day: day,
        starred: starred,
        accountId: cash ? _cash : _bank,
      ),
    );
    Future<void> move(int amount, int to) => _finance.saveTransfer(
      TransferDraft(fromId: _bank, toId: to, amount: _priced(amount), day: day),
    );
    int around(int base) => (base * (0.8 + _random.nextDouble() * 0.4)).round();

    _goTo(day, 12 * 60 + 20);
    if (day.day == 1) {
      await add(_l10n.sampleMoneySalary, 342000, 'salary', kind: EntryKind.income);
    }
    if (day.day == 3) await add(_l10n.sampleMoneyRent, 98000, 'housing');
    if (day.day == 5) await move(35000, _savings);
    if (_today.difference(day) % 14 == 2) await move(10000, _cash);
    if (_today.difference(day) == 13) {
      await add(
        _l10n.sampleMoneyFreelance,
        45000,
        'freelance',
        kind: EntryKind.income,
        starred: true,
      );
    }
    if (_today.difference(day) == 30) {
      await add(_l10n.sampleMoneyShoes, 14900, 'shopping', starred: true);
    }
    switch (day.weekday) {
      case DateTime.monday:
        await add(_l10n.sampleMoneyTrain, 1850, 'transport');
      case DateTime.tuesday:
        await add(_l10n.sampleMoneySupermarket, around(3900), 'groceries');
      case DateTime.wednesday:
        await add(_l10n.sampleMoneyLunch, around(1250), 'dining', cash: true);
      case DateTime.thursday:
        await add(_l10n.sampleMoneyCoffee, around(780), 'dining', cash: true);
        if (_chance(0.35)) await add(_l10n.sampleMoneyPharmacy, around(1600), 'health');
      case DateTime.friday:
        await add(_l10n.sampleMoneyDinner, around(3400), 'dining');
        if (_chance(0.4)) await add(_l10n.sampleMoneyFuel, around(4200), 'transport');
      case DateTime.saturday:
        await add(_l10n.sampleMoneyMarket, around(2900), 'groceries', cash: true);
        if (_chance(0.5)) await add(_l10n.sampleMoneyCinema, around(1400), 'leisure');
      case DateTime.sunday:
        if (_chance(0.4)) await add(_l10n.sampleMoneyBooks, around(2200), 'leisure');
    }
  }

  late final _highlights = [
    _l10n.sampleDay1, _l10n.sampleDay2, _l10n.sampleDay3, _l10n.sampleDay4, //
    _l10n.sampleDay5, _l10n.sampleDay6, _l10n.sampleDay7, _l10n.sampleDay8,
    _l10n.sampleDay9, _l10n.sampleDay10,
  ];

  Future<void> _writeJournal(Day day) async {
    _goTo(day, 21 * 60 + 30);
    final mood = _pick(const [
      Mood.low,
      Mood.steady,
      Mood.steady,
      Mood.good,
      Mood.good,
      Mood.good,
      Mood.radiant,
      Mood.radiant,
    ]);
    final prompts = JournalPrompt.forDay(day);
    await _journal.save(
      JournalDraft(
        day: day,
        mood: mood,
        rating: 4 + mood.index + _random.nextInt(2),
        highlight: _highlights[day.epoch % _highlights.length],
        reflection: _chance(0.55)
            ? _pick([_l10n.sampleReflection1, _l10n.sampleReflection2, _l10n.sampleReflection3])
            : '',
        answers: {
          if (prompts.contains(JournalPrompt.grateful))
            JournalPrompt.grateful: _l10n.sampleAnswer1,
          if (prompts.contains(JournalPrompt.learned))
            JournalPrompt.learned: _l10n.sampleAnswer2,
        },
      ),
    );
  }

  /// Unlocks what the data has earned by the end of [day].
  Future<void> _earnBadges(Day day) async {
    _goTo(day, 22 * 60);
    final habits = await _habits.watchHabits().first;
    final data = DataSnapshot(
      today: day,
      tasks: await _tasks.watchAll().first,
      habits: habits,
      habitProgress: HabitProgress.all(habits, await _habits.watchLogs().first),
      goals: await _goals.watchAll().first,
      notes: await _notes.watchAll().first,
      entries: await _finance.watchEntries().first,
      events: await _events.watchAll().first,
      sessions: await _focus.watchSessions().first,
      journal: await _journal.watchAll().first,
      reviews: await _reviews.watchReviews().first,
      xp: await _experience.watchEvents().first,
    );
    final metrics = ActivityMetrics(data);
    for (final badge in Achievement.values) {
      if (badge.isReached(metrics)) await _experience.unlock(badge.name, xp: badge.xp);
    }
  }

  Future<void> _createOpenTasks(int portfolio) async {
    Future<int> add(
      String title, {
      Day? due,
      int? at,
      TaskPriority priority = TaskPriority.none,
      String category = 'personal',
      String description = '',
      List<SubtaskDraft> steps = const [],
      List<String> tags = const [],
      Recurrence? repeat,
      int? goal,
    }) => _tasks.save(
      TaskDraft(
        title: title,
        description: description,
        priority: priority,
        categoryId: _category(CategoryModule.task, category),
        goalId: goal,
        dueDay: due,
        dueMinutes: at,
        recurrence: repeat,
        subtasks: steps,
        tags: tags,
      ),
    );

    _goTo(_today, 7 * 60);
    final today = _today;
    await add(
      _l10n.sampleTaskSlides,
      due: today,
      at: 16 * 60,
      priority: TaskPriority.high,
      category: 'work',
      description: _l10n.sampleTaskSlidesInfo,
      tags: [_l10n.sampleTagDeep],
      steps: [
        SubtaskDraft(title: _l10n.sampleTaskSlidesStep1, done: true),
        SubtaskDraft(title: _l10n.sampleTaskSlidesStep2, done: true),
        SubtaskDraft(title: _l10n.sampleTaskSlidesStep3),
      ],
    );
    await add(
      _l10n.sampleTaskCase,
      due: today,
      priority: TaskPriority.medium,
      category: 'work',
      goal: portfolio,
      tags: [_l10n.sampleTagDeep],
    );
    await add(
      _l10n.sampleTaskGroceries,
      due: today,
      at: 18 * 60,
      category: 'errands',
      tags: [_l10n.sampleTagKitchen],
    );
    await add(_l10n.sampleTaskCall, due: today, tags: [_l10n.sampleTagQuick]);
    final doneToday = [
      await add(
        _l10n.sampleTaskStandup,
        due: today,
        at: 9 * 60 + 30,
        category: 'work',
        repeat: const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1, 2, 3, 4, 5}),
      ),
      await add(
        _l10n.sampleTaskInbox,
        due: today,
        priority: TaskPriority.medium,
        category: 'work',
        tags: [_l10n.sampleTagQuick],
      ),
      await add(
        _l10n.sampleTaskPlants,
        due: today,
        category: 'home',
        repeat: const Recurrence(unit: RecurrenceUnit.daily, interval: 3),
      ),
    ];
    await add(
      _l10n.sampleTaskBill,
      due: today.addDays(-1),
      priority: TaskPriority.high,
      category: 'work',
    );
    await add(_l10n.sampleTaskDentist, due: today.addDays(-3), category: 'errands');
    await add(
      _l10n.sampleTaskHero,
      due: today.addDays(1),
      priority: TaskPriority.medium,
      category: 'work',
      goal: portfolio,
    );
    await add(_l10n.sampleTaskShoes, due: today.addDays(2), category: 'errands');
    await add(_l10n.sampleTaskReport, due: today.addDays(3), at: 11 * 60, category: 'work');
    await add(
      _l10n.sampleTaskHotel,
      due: today.addDays(5),
      priority: TaskPriority.low,
      tags: [_l10n.sampleTagTravel],
    );
    await add(
      _l10n.sampleTaskPassport,
      due: today.addDays(12),
      priority: TaskPriority.medium,
      tags: [_l10n.sampleTagTravel],
    );
    for (final (i, id) in doneToday.indexed) {
      _goTo(today, 8 * 60 + 20 + i * 45);
      await _tasks.setDone(id, done: true);
    }
  }

  Future<void> _createEvents() async {
    _goTo(_today, 7 * 60);
    Future<void> add(
      String title,
      Day start,
      Hue hue, {
      Day? end,
      int? from,
      int? to,
      String place = '',
    }) => _events.save(
      EventDraft(
        title: title,
        location: place,
        startDay: start,
        endDay: end ?? start,
        startMinutes: from,
        endMinutes: to,
        hue: hue,
        reminderOffset: from == null ? null : 30,
      ),
    );
    await add(
      _l10n.sampleEventDinner,
      _today,
      Hue.rose,
      from: 19 * 60 + 30,
      to: 21 * 60 + 30,
      place: _l10n.sampleEventDinnerPlace,
    );
    await add(
      _l10n.sampleEventWorkshop,
      _today.addDays(1),
      Hue.sky,
      from: 14 * 60,
      to: 16 * 60,
      place: _l10n.sampleEventWorkshopPlace,
    );
    await add(
      _l10n.sampleEventDentist,
      _today.addDays(4),
      Hue.tide,
      from: 10 * 60 + 15,
      to: 11 * 60,
    );
    await add(_l10n.sampleEventTrip, _today.addDays(9), Hue.leaf, end: _today.addDays(11));
    await add(
      _l10n.sampleEventConcert,
      _today.addDays(16),
      Hue.iris,
      from: 20 * 60,
      to: 22 * 60,
    );
  }

  Future<void> _createNotes() async {
    Future<int> add(
      int daysAgo,
      String title, {
      String body = '',
      List<(TextMark, int line)> lineMarks = const [],
      Hue? hue,
      String? category,
      List<NoteCheckDraft> checks = const [],
      List<String> tags = const [],
    }) {
      _goTo(_today.addDays(-daysAgo), 13 * 60 + 5);
      final document = RichDocument(text: body);
      final lines = body.split('\n');
      for (final (mark, line) in lineMarks) {
        if (line >= lines.length) continue;
        final start = lines.take(line).fold(0, (sum, l) => sum + l.length + 1);
        document.setMark(start, start + lines[line].length, mark, on: true);
      }
      return _notes.save(
        NoteDraft(
          kind: checks.isEmpty ? NoteKind.text : NoteKind.checklist,
          title: title,
          body: checks.isEmpty ? document.encode() : '',
          plainText: body,
          hue: hue,
          categoryId: category == null ? null : _category(CategoryModule.note, category),
          checks: checks,
          tags: tags,
        ),
      );
    }

    await add(
      16,
      _l10n.sampleNoteQuoteTitle,
      body: _l10n.sampleNoteQuote,
      hue: Hue.rose,
      lineMarks: const [(TextMark.quote, 0)],
    );
    await add(
      12,
      _l10n.sampleNotePastaTitle,
      body: _l10n.sampleNotePasta,
      hue: Hue.leaf,
      tags: [_l10n.sampleTagKitchen],
    );
    await add(
      9,
      _l10n.sampleNoteBooksTitle,
      category: 'personal',
      checks: [
        NoteCheckDraft(content: _l10n.sampleNoteBooks1, done: true),
        NoteCheckDraft(content: _l10n.sampleNoteBooks2),
        NoteCheckDraft(content: _l10n.sampleNoteBooks3),
      ],
    );
    await add(
      5,
      _l10n.sampleNoteMeetingTitle,
      body: _l10n.sampleNoteMeeting,
      category: 'work',
      lineMarks: const [(TextMark.heading, 0)],
    );
    await add(
      2,
      _l10n.sampleNoteMarketTitle,
      hue: Hue.tide,
      tags: [_l10n.sampleTagKitchen],
      checks: [
        NoteCheckDraft(content: _l10n.sampleNoteMarket1, done: true),
        NoteCheckDraft(content: _l10n.sampleNoteMarket2, done: true),
        NoteCheckDraft(content: _l10n.sampleNoteMarket3),
        NoteCheckDraft(content: _l10n.sampleNoteMarket4),
      ],
    );
    final ideas = await add(
      1,
      _l10n.sampleNoteIdeasTitle,
      body: _l10n.sampleNoteIdeas,
      category: 'ideas',
      lineMarks: const [(TextMark.bold, 0)],
    );
    final kyoto = await add(
      3,
      _l10n.sampleNoteKyotoTitle,
      body: _l10n.sampleNoteKyoto,
      hue: Hue.sky,
      tags: [_l10n.sampleTagTravel],
      lineMarks: const [(TextMark.heading, 0), (TextMark.highlight, 1)],
    );
    await _notes.setPinned(kyoto, pinned: true);
    await _notes.setPinned(ideas, pinned: true);
    await _notes.setFavorite(kyoto, favorite: true);
  }

  Future<void> _createBudgets() async {
    Future<void> set(String? category, int amount) => _finance.setBudget(
      categoryId: category == null ? null : _category(CategoryModule.expense, category),
      amount: _priced(amount),
    );
    await set(null, 210000);
    await set('groceries', 38000);
    await set('dining', 24000);
    await set('leisure', 9000);
  }
}
