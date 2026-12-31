import 'dart:convert';

import '../../../core/domain/day.dart';
import '../../achievements/domain/achievement.dart' show Aura;
import '../../calendar/domain/agenda.dart' show AgendaKind, CalendarView;
import '../../finance/domain/money_months.dart';
import '../../focus/domain/focus.dart';
import '../../notes/domain/note.dart' show NoteOrder;
import '../../tasks/domain/task_filters.dart' show SavedFilter, TaskOrder, TaskSwipe;

enum ThemeChoice { system, light, dark }

enum ReminderTopic {
  tasks,
  habits,
  events,
  subscriptions,
  focus,
  budgets,
  journal,
  review,
  backup,
  goals,
  summary,
}

enum DashboardTile {
  agenda,
  overdue,
  habits,
  goals,
  focus,
  money,
  mood,
  intentions,
  memories,
  spark,
}

class DashboardLayout {
  const DashboardLayout({this.order = DashboardTile.values, this.hidden = const {}});

  factory DashboardLayout.decode(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    List<DashboardTile> read(String key) => [
      for (final name in (json[key] as List<dynamic>? ?? const []))
        ...DashboardTile.values.where((t) => t.name == name),
    ];
    final order = read('order');
    // A tile that is new since then goes behind the one it follows by default.
    for (final (i, tile) in DashboardTile.values.indexed) {
      if (order.contains(tile)) continue;
      final before = i == 0 ? -1 : order.indexOf(DashboardTile.values[i - 1]);
      order.insert(before + 1, tile);
    }
    return DashboardLayout(order: order, hidden: read('hidden').toSet());
  }

  final List<DashboardTile> order;
  final Set<DashboardTile> hidden;

  List<DashboardTile> get visible => [
    for (final tile in order)
      if (!hidden.contains(tile)) tile,
  ];

  String encode() => jsonEncode({
    'order': [for (final t in order) t.name],
    'hidden': [for (final t in hidden) t.name],
  });
}

/// When a day begins and ends, in minutes after midnight. A day may end after
/// midnight, but the hours past it belong to the next one.
class DayHours {
  const DayHours({this.start = 6 * 60, this.end = 23 * 60});

  final int start;
  final int end;

  int get _length => end > start ? end - start : 1440 - start;

  /// The share of the day that has passed at [minutes].
  double passed(int minutes) => ((minutes - start) / _length).clamp(0, 1).toDouble();

  @override
  bool operator ==(Object other) =>
      other is DayHours && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}

/// One thing the user can choose: how it lies in the database, and what it is
/// until someone changes it. Several rows may belong together.
///
/// A new setting needs a line here and a getter in [AppSettings], and nothing
/// else. What is not known here stays in the database as it is.
final class Setting<T> {
  const Setting._(this._read, this._write);

  final T Function(Map<String, String> rows) _read;
  final Map<String, String> Function(T value) _write;

  static final onboarded = _flag('onboarded');
  static final displayName = _text('displayName');
  static final theme = _choice('theme', ThemeChoice.values);
  static final pureBlack = _flag('pureBlack');
  static final aura = _choice('aura', Aura.values);
  static final reducedEffects = _flag('reducedEffects');
  static final localeCode = Setting<String?>._(
    (rows) => (rows['localeCode'] ?? '').isEmpty ? null : rows['localeCode'],
    (code) => {'localeCode': code ?? ''},
  );
  static final currency = _text('currency', 'USD');
  static final firstWeekday = _number('firstWeekday', DateTime.monday, max: 7);
  static final appLock = _flag('appLock');
  static final lockAfterSeconds = _number(
    'lockAfterSeconds',
    30,
    min: 0,
    max: AppSettings.lockDelays.last,
  );
  static final hideContent = _flag('hideContent');

  // It is newer than the lock and began as a part of it.
  static final hideTitles = Setting<bool>._(
    (rows) => (rows['hideTitles'] ?? rows['appLock']) == 'true',
    (on) => {'hideTitles': '$on'},
  );
  static final hideButtons = _flag('hideButtons');
  static final celebrations = _flag('celebrations', usually: true);
  static final lastBackup = Setting<Day?>._(
    (rows) => Day.tryParse(rows['lastBackup'] ?? ''),
    (day) => {'lastBackup': day?.iso ?? ''},
  );
  static final journalPrompts = _flag('journalPrompts', usually: true);
  static final journalMinutes = _time('journalMinutes');
  static final reviewMinutes = _time('reviewMinutes');
  static final summaryMinutes = _time('summaryMinutes');
  static final snoozeMinutes = _number('snoozeMinutes', 60);
  static final mutedTopics = Setting<Set<ReminderTopic>>._(
    (rows) => {
      for (final name in (rows['mutedTopics'] ?? '').split(','))
        ...ReminderTopic.values.where((t) => t.name == name),
    },
    (topics) => {
      'mutedTopics': [for (final t in topics) t.name].join(','),
    },
  );
  static final allDayReminderMinutes = _number('allDayReminderMinutes', 9 * 60, min: 0);
  static final focusPlan = Setting<FocusPlan>._(
    (rows) {
      const usual = FocusPlan();
      return FocusPlan(
        focusMinutes: _within(rows['focusMinutes']) ?? usual.focusMinutes,
        shortBreakMinutes: _within(rows['shortBreakMinutes']) ?? usual.shortBreakMinutes,
        longBreakMinutes: _within(rows['longBreakMinutes']) ?? usual.longBreakMinutes,
        rounds: _within(rows['focusRounds']) ?? usual.rounds,
        dailyGoalMinutes: _within(rows['focusDailyGoal']) ?? usual.dailyGoalMinutes,
        autoStart: rows['focusAutoStart'] == 'true',
        keepAwake: rows['focusKeepAwake'] == 'true',
        openEnded: rows['focusOpenEnded'] == 'true',
      );
    },
    (plan) => {
      'focusMinutes': '${plan.focusMinutes}',
      'shortBreakMinutes': '${plan.shortBreakMinutes}',
      'longBreakMinutes': '${plan.longBreakMinutes}',
      'focusRounds': '${plan.rounds}',
      'focusDailyGoal': '${plan.dailyGoalMinutes}',
      'focusAutoStart': '${plan.autoStart}',
      'focusKeepAwake': '${plan.keepAwake}',
      'focusOpenEnded': '${plan.openEnded}',
    },
  );
  static final focusPresets = _json<List<FocusPreset>>(
    'focusPresets',
    const [],
    FocusPreset.decode,
    FocusPreset.encode,
  );
  static final taskOrder = _choice('taskOrder', TaskOrder.values);
  static final taskFilters = _json<List<SavedFilter>>(
    'taskFilters',
    const [],
    SavedFilter.decode,
    SavedFilter.encode,
  );
  static final swipeForward = _choice('swipeForward', TaskSwipe.values);
  static final swipeBack = Setting<TaskSwipe>._(
    (rows) =>
        TaskSwipe.values.where((swipe) => swipe.name == rows['swipeBack']).firstOrNull ??
        TaskSwipe.postpone,
    (swipe) => {'swipeBack': swipe.name},
  );
  static final checksDoneLast = _flag('checksDoneLast');
  static final noteOrder = _choice('noteOrder', NoteOrder.values);
  static final calendarView = _choice('calendarView', CalendarView.values);

  // Kept as what is hidden, so that a new kind is shown.
  static final calendarKinds = Setting<Set<AgendaKind>>._(
    (rows) {
      final hidden = (rows['calendarHidden'] ?? '').split(',');
      return {
        for (final kind in AgendaKind.values)
          if (!hidden.contains(kind.name)) kind,
      };
    },
    (kinds) => {
      'calendarHidden': [
        for (final kind in AgendaKind.values)
          if (!kinds.contains(kind)) kind.name,
      ].join(','),
    },
  );
  static final dashboard = _json(
    'dashboard',
    const DashboardLayout(),
    DashboardLayout.decode,
    (layout) => layout.encode(),
  );
  static final moneyMonths = Setting<MoneyMonths>._(
    (rows) => MoneyMonths(
      startDay: _within(rows['moneyStartDay'], max: 31) ?? const MoneyMonths().startDay,
      carryOver: switch (rows['moneyCarryOver']) {
        'true' => CarryOver.last,
        'all' => CarryOver.all,
        _ => CarryOver.off,
      },
    ),
    (months) => {
      'moneyStartDay': '${months.startDay}',
      'moneyCarryOver': switch (months.carryOver) {
        CarryOver.off => 'false',
        CarryOver.last => 'true',
        CarryOver.all => 'all',
      },
    },
  );
  static final dayHours = Setting<DayHours>._(
    (rows) => DayHours(
      start: _within(rows['dayStart'], min: 0, max: 1439) ?? const DayHours().start,
      end: _within(rows['dayEnd'], min: 0, max: 1439) ?? const DayHours().end,
    ),
    (hours) => {'dayStart': '${hours.start}', 'dayEnd': '${hours.end}'},
  );

  static Setting<bool> _flag(String name, {bool usually = false}) => Setting._(
    (rows) => usually ? rows[name] != 'false' : rows[name] == 'true',
    (on) => {name: '$on'},
  );

  static Setting<String> _text(String name, [String usual = '']) =>
      Setting._((rows) => rows[name] ?? usual, (text) => {name: text});

  /// The first of [values] is the usual one.
  static Setting<T> _choice<T extends Enum>(String name, List<T> values) => Setting._(
    (rows) => values.where((value) => value.name == rows[name]).firstOrNull ?? values.first,
    (value) => {name: value.name},
  );

  static Setting<int> _number(String name, int usual, {int min = 1, int max = 1440}) =>
      Setting._(
        (rows) => _within(rows[name], min: min, max: max) ?? usual,
        (number) => {name: '$number'},
      );

  /// A time of the day, or null for off.
  static Setting<int?> _time(String name) => Setting._(
    (rows) => _within(rows[name], min: 0, max: 1439),
    (minutes) => {name: '${minutes ?? ''}'},
  );

  static Setting<T> _json<T>(
    String name,
    T usual,
    T Function(String raw) decode,
    String Function(T value) encode,
  ) => Setting._((rows) {
    final raw = rows[name];
    if (raw == null) return usual;
    try {
      return decode(raw);
    } on Object {
      return usual;
    }
  }, (value) => {name: encode(value)});

  static int? _within(String? raw, {int min = 1, int max = 1440}) {
    final value = int.tryParse(raw ?? '');
    return value == null || value < min || value > max ? null : value;
  }
}

/// Everything that can be chosen, as it is right now.
class AppSettings {
  AppSettings([this.rows = const {}]);

  /// What is in the database, by name.
  final Map<String, String> rows;
  final _known = <Setting<Object?>, Object?>{};

  T of<T>(Setting<T> setting) => _known.putIfAbsent(setting, () => setting._read(rows)) as T;

  /// The same with one thing changed.
  AppSettings having<T>(Setting<T> setting, T value) =>
      AppSettings({...rows, ...setting._write(value)});

  /// The choices for [lockAfterSeconds] and [snoozeMinutes].
  static const lockDelays = [0, 30, 60, 300, 900];
  static const snoozeChoices = [10, 15, 30, 60, 120, 180];

  bool get onboarded => of(Setting.onboarded);
  String get displayName => of(Setting.displayName);
  ThemeChoice get theme => of(Setting.theme);

  /// Whether the dark theme is black all the way, which saves power on many
  /// screens.
  bool get pureBlack => of(Setting.pureBlack);
  Aura get aura => of(Setting.aura);
  bool get reducedEffects => of(Setting.reducedEffects);

  /// Null follows the device language.
  String? get localeCode => of(Setting.localeCode);
  String get currency => of(Setting.currency);

  /// The day weeks begin on, 1 for Monday.
  int get firstWeekday => of(Setting.firstWeekday);

  /// Ask for fingerprint, face or phone PIN before showing anything.
  bool get appLock => of(Setting.appLock);

  /// Leaving the app for less than this, for example to copy something, does
  /// not lock it.
  int get lockAfterSeconds => of(Setting.lockAfterSeconds);

  /// Keep the app's content out of the list of recent apps.
  bool get hideContent => of(Setting.hideContent);

  /// Whether reminders and widgets only say that there is something, and not
  /// what.
  bool get hideTitles => of(Setting.hideTitles);

  /// Whether reminders come without buttons, which work without the lock.
  bool get hideButtons => appLock && of(Setting.hideButtons);

  /// Whether badges and levels are celebrated on the whole screen.
  bool get celebrations => of(Setting.celebrations);

  /// When a backup was last saved.
  Day? get lastBackup => of(Setting.lastBackup);

  /// When to be reminded of the journal, every day, and of the weekly review,
  /// on the last day of the week. Null is off.
  int? get journalMinutes => of(Setting.journalMinutes);
  int? get reviewMinutes => of(Setting.reviewMinutes);

  /// When to get an overview of the day, every day. Null is off.
  int? get summaryMinutes => of(Setting.summaryMinutes);

  /// How much later a reminder comes back when it is put off.
  int get snoozeMinutes => of(Setting.snoozeMinutes);
  Set<ReminderTopic> get mutedTopics => of(Setting.mutedTopics);

  /// Reminder time for tasks without a due time.
  int get allDayReminderMinutes => of(Setting.allDayReminderMinutes);
  FocusPlan get focusPlan => of(Setting.focusPlan);

  /// The rhythms the user has given a name.
  List<FocusPreset> get focusPresets => of(Setting.focusPresets);
  TaskOrder get taskOrder => of(Setting.taskOrder);
  List<SavedFilter> get taskFilters => of(Setting.taskFilters);

  /// What a swipe over a task does, in the direction of reading and against it.
  TaskSwipe get swipeForward => of(Setting.swipeForward);
  TaskSwipe get swipeBack => of(Setting.swipeBack);

  /// Whether what is ticked off in a checklist moves to its end.
  bool get checksDoneLast => of(Setting.checksDoneLast);

  /// Whether the journal asks questions besides those of the user.
  bool get journalPrompts => of(Setting.journalPrompts);
  NoteOrder get noteOrder => of(Setting.noteOrder);

  /// How the calendar was left, and what it shows.
  CalendarView get calendarView => of(Setting.calendarView);
  Set<AgendaKind> get calendarKinds => of(Setting.calendarKinds);
  DashboardLayout get dashboard => of(Setting.dashboard);
  MoneyMonths get moneyMonths => of(Setting.moneyMonths);
  DayHours get dayHours => of(Setting.dayHours);
}

abstract interface class SettingsRepository {
  Stream<AppSettings> watch();
  Future<AppSettings> load();

  /// Writes what is different from before.
  Future<void> save(AppSettings settings);
}
