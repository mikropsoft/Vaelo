import 'dart:convert';

import '../../../core/domain/day.dart';
import '../../achievements/domain/achievement.dart' show Aura;
import '../../finance/domain/money_months.dart';
import '../../focus/domain/focus.dart';
import '../../notes/domain/note.dart' show NoteOrder;
import '../../tasks/domain/task_filters.dart' show TaskOrder;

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

class AppSettings {
  const AppSettings({
    this.onboarded = false,
    this.displayName = '',
    this.theme = ThemeChoice.system,
    this.pureBlack = false,
    this.aura = Aura.dawn,
    this.reducedEffects = false,
    this.localeCode,
    this.currency = 'USD',
    this.firstWeekday = DateTime.monday,
    this.appLock = false,
    this.lockAfterSeconds = 30,
    this.hideContent = false,
    this.hideTitles = false,
    this.celebrations = true,
    this.lastBackup,
    this.journalMinutes,
    this.reviewMinutes,
    this.summaryMinutes,
    this.snoozeMinutes = 60,
    this.mutedTopics = const {},
    this.allDayReminderMinutes = 9 * 60,
    this.focusPlan = const FocusPlan(),
    this.taskOrder = TaskOrder.own,
    this.noteOrder = NoteOrder.edited,
    this.dashboard = const DashboardLayout(),
    this.moneyMonths = const MoneyMonths(),
    this.dayHours = const DayHours(),
  });

  factory AppSettings.fromMap(Map<String, String> map) {
    const defaults = AppSettings();
    T enumOr<T extends Enum>(String key, List<T> values, T fallback) =>
        values.where((v) => v.name == map[key]).firstOrNull ?? fallback;
    int? minutesOf(String key, {int min = 0, int max = 1440}) {
      final value = int.tryParse(map[key] ?? '');
      return value == null || value < min || value > max ? null : value;
    }

    int intOr(String key, int fallback, {int min = 1}) => minutesOf(key, min: min) ?? fallback;

    var dashboard = defaults.dashboard;
    if (map['dashboard'] case final raw?) {
      try {
        dashboard = DashboardLayout.decode(raw);
      } on Object {
        dashboard = defaults.dashboard;
      }
    }
    final plan = defaults.focusPlan;
    return AppSettings(
      onboarded: map['onboarded'] == 'true',
      displayName: map['displayName'] ?? '',
      theme: enumOr('theme', ThemeChoice.values, defaults.theme),
      pureBlack: map['pureBlack'] == 'true',
      aura: enumOr('aura', Aura.values, defaults.aura),
      reducedEffects: map['reducedEffects'] == 'true',
      localeCode: (map['localeCode'] ?? '').isEmpty ? null : map['localeCode'],
      currency: map['currency'] ?? defaults.currency,
      firstWeekday: intOr('firstWeekday', defaults.firstWeekday).clamp(1, 7),
      appLock: map['appLock'] == 'true',
      lockAfterSeconds: intOr(
        'lockAfterSeconds',
        defaults.lockAfterSeconds,
        min: 0,
      ).clamp(0, lockDelays.last),
      hideContent: map['hideContent'] == 'true',
      // It is newer than the lock and began as a part of it.
      hideTitles: (map['hideTitles'] ?? map['appLock']) == 'true',
      celebrations: map['celebrations'] != 'false',
      lastBackup: Day.tryParse(map['lastBackup'] ?? ''),
      journalMinutes: minutesOf('journalMinutes', max: 1439),
      reviewMinutes: minutesOf('reviewMinutes', max: 1439),
      summaryMinutes: minutesOf('summaryMinutes', max: 1439),
      snoozeMinutes: intOr('snoozeMinutes', defaults.snoozeMinutes),
      mutedTopics: {
        for (final name in (map['mutedTopics'] ?? '').split(','))
          ...ReminderTopic.values.where((t) => t.name == name),
      },
      allDayReminderMinutes: intOr(
        'allDayReminderMinutes',
        defaults.allDayReminderMinutes,
        min: 0,
      ),
      focusPlan: FocusPlan(
        focusMinutes: intOr('focusMinutes', plan.focusMinutes),
        shortBreakMinutes: intOr('shortBreakMinutes', plan.shortBreakMinutes),
        longBreakMinutes: intOr('longBreakMinutes', plan.longBreakMinutes),
        rounds: intOr('focusRounds', plan.rounds),
        dailyGoalMinutes: intOr('focusDailyGoal', plan.dailyGoalMinutes),
        autoStart: map['focusAutoStart'] == 'true',
        keepAwake: map['focusKeepAwake'] == 'true',
      ),
      taskOrder: enumOr('taskOrder', TaskOrder.values, defaults.taskOrder),
      noteOrder: enumOr('noteOrder', NoteOrder.values, defaults.noteOrder),
      dashboard: dashboard,
      moneyMonths: MoneyMonths(
        startDay: intOr('moneyStartDay', defaults.moneyMonths.startDay).clamp(1, 31),
        carryOver: switch (map['moneyCarryOver']) {
          'true' => CarryOver.last,
          'all' => CarryOver.all,
          _ => CarryOver.off,
        },
      ),
      dayHours: DayHours(
        start: minutesOf('dayStart', max: 1439) ?? defaults.dayHours.start,
        end: minutesOf('dayEnd', max: 1439) ?? defaults.dayHours.end,
      ),
    );
  }

  /// The choices for [lockAfterSeconds] and [snoozeMinutes].
  static const lockDelays = [0, 30, 60, 300, 900];
  static const snoozeChoices = [10, 15, 30, 60, 120, 180];

  final bool onboarded;
  final String displayName;
  final ThemeChoice theme;

  /// Whether the dark theme is black all the way, which saves power on many
  /// screens.
  final bool pureBlack;
  final Aura aura;
  final bool reducedEffects;

  /// Null follows the device language.
  final String? localeCode;
  final String currency;

  /// The day weeks begin on, 1 for Monday.
  final int firstWeekday;

  /// Ask for fingerprint, face or phone PIN before showing anything.
  final bool appLock;

  /// Leaving the app for less than this, for example to copy something, does
  /// not lock it.
  final int lockAfterSeconds;

  /// Keep the app's content out of the list of recent apps.
  final bool hideContent;

  /// Whether reminders only say that there is something, and not what.
  final bool hideTitles;

  /// Whether badges and levels are celebrated on the whole screen.
  final bool celebrations;

  /// When a backup was last saved.
  final Day? lastBackup;

  /// When to be reminded of the journal, every day, and of the weekly review,
  /// on the last day of the week. Null is off.
  final int? journalMinutes;
  final int? reviewMinutes;

  /// When to get an overview of the day, every day. Null is off.
  final int? summaryMinutes;

  /// How much later a reminder comes back when it is put off.
  final int snoozeMinutes;
  final Set<ReminderTopic> mutedTopics;

  /// Reminder time for tasks without a due time.
  final int allDayReminderMinutes;
  final FocusPlan focusPlan;
  final TaskOrder taskOrder;
  final NoteOrder noteOrder;
  final DashboardLayout dashboard;
  final MoneyMonths moneyMonths;
  final DayHours dayHours;

  Map<String, String> toMap() => {
    'onboarded': '$onboarded',
    'displayName': displayName,
    'theme': theme.name,
    'pureBlack': '$pureBlack',
    'aura': aura.name,
    'reducedEffects': '$reducedEffects',
    'localeCode': localeCode ?? '',
    'currency': currency,
    'firstWeekday': '$firstWeekday',
    'appLock': '$appLock',
    'lockAfterSeconds': '$lockAfterSeconds',
    'hideContent': '$hideContent',
    'hideTitles': '$hideTitles',
    'celebrations': '$celebrations',
    'lastBackup': lastBackup?.iso ?? '',
    'journalMinutes': '${journalMinutes ?? ''}',
    'reviewMinutes': '${reviewMinutes ?? ''}',
    'summaryMinutes': '${summaryMinutes ?? ''}',
    'snoozeMinutes': '$snoozeMinutes',
    'mutedTopics': [for (final t in mutedTopics) t.name].join(','),
    'allDayReminderMinutes': '$allDayReminderMinutes',
    'focusMinutes': '${focusPlan.focusMinutes}',
    'shortBreakMinutes': '${focusPlan.shortBreakMinutes}',
    'longBreakMinutes': '${focusPlan.longBreakMinutes}',
    'focusRounds': '${focusPlan.rounds}',
    'focusDailyGoal': '${focusPlan.dailyGoalMinutes}',
    'focusAutoStart': '${focusPlan.autoStart}',
    'focusKeepAwake': '${focusPlan.keepAwake}',
    'taskOrder': taskOrder.name,
    'noteOrder': noteOrder.name,
    'dashboard': dashboard.encode(),
    'moneyStartDay': '${moneyMonths.startDay}',
    'moneyCarryOver': switch (moneyMonths.carryOver) {
      CarryOver.off => 'false',
      CarryOver.last => 'true',
      CarryOver.all => 'all',
    },
    'dayStart': '${dayHours.start}',
    'dayEnd': '${dayHours.end}',
  };

  AppSettings copyWith({
    bool? onboarded,
    String? displayName,
    ThemeChoice? theme,
    bool? pureBlack,
    Aura? aura,
    bool? reducedEffects,
    String? Function()? localeCode,
    String? currency,
    int? firstWeekday,
    bool? appLock,
    int? lockAfterSeconds,
    bool? hideContent,
    bool? hideTitles,
    bool? celebrations,
    Day? Function()? lastBackup,
    int? Function()? journalMinutes,
    int? Function()? reviewMinutes,
    int? Function()? summaryMinutes,
    int? snoozeMinutes,
    Set<ReminderTopic>? mutedTopics,
    int? allDayReminderMinutes,
    FocusPlan? focusPlan,
    TaskOrder? taskOrder,
    NoteOrder? noteOrder,
    DashboardLayout? dashboard,
    MoneyMonths? moneyMonths,
    DayHours? dayHours,
  }) => AppSettings(
    onboarded: onboarded ?? this.onboarded,
    displayName: displayName ?? this.displayName,
    theme: theme ?? this.theme,
    pureBlack: pureBlack ?? this.pureBlack,
    aura: aura ?? this.aura,
    reducedEffects: reducedEffects ?? this.reducedEffects,
    localeCode: localeCode == null ? this.localeCode : localeCode(),
    currency: currency ?? this.currency,
    firstWeekday: firstWeekday ?? this.firstWeekday,
    appLock: appLock ?? this.appLock,
    lockAfterSeconds: lockAfterSeconds ?? this.lockAfterSeconds,
    hideContent: hideContent ?? this.hideContent,
    hideTitles: hideTitles ?? this.hideTitles,
    celebrations: celebrations ?? this.celebrations,
    lastBackup: lastBackup == null ? this.lastBackup : lastBackup(),
    journalMinutes: journalMinutes == null ? this.journalMinutes : journalMinutes(),
    reviewMinutes: reviewMinutes == null ? this.reviewMinutes : reviewMinutes(),
    summaryMinutes: summaryMinutes == null ? this.summaryMinutes : summaryMinutes(),
    snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
    mutedTopics: mutedTopics ?? this.mutedTopics,
    allDayReminderMinutes: allDayReminderMinutes ?? this.allDayReminderMinutes,
    focusPlan: focusPlan ?? this.focusPlan,
    taskOrder: taskOrder ?? this.taskOrder,
    noteOrder: noteOrder ?? this.noteOrder,
    dashboard: dashboard ?? this.dashboard,
    moneyMonths: moneyMonths ?? this.moneyMonths,
    dayHours: dayHours ?? this.dayHours,
  );
}

abstract interface class SettingsRepository {
  Stream<AppSettings> watch();
  Future<AppSettings> load();
  Future<void> save(AppSettings settings);
}
