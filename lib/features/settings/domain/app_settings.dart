import 'dart:convert';

import '../../../core/domain/day.dart';
import '../../achievements/domain/achievement.dart' show Aura;
import '../../focus/domain/focus.dart';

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
}

enum DashboardTile { agenda, overdue, habits, goals, focus, money, mood, intentions, spark }

class DashboardLayout {
  const DashboardLayout({this.order = DashboardTile.values, this.hidden = const {}});

  factory DashboardLayout.decode(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    List<DashboardTile> read(String key) => [
      for (final name in (json[key] as List<dynamic>? ?? const []))
        ...DashboardTile.values.where((t) => t.name == name),
    ];
    final order = read('order');
    return DashboardLayout(
      order: [...order, ...DashboardTile.values.where((t) => !order.contains(t))],
      hidden: read('hidden').toSet(),
    );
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

class AppSettings {
  const AppSettings({
    this.onboarded = false,
    this.displayName = '',
    this.theme = ThemeChoice.system,
    this.aura = Aura.dawn,
    this.reducedEffects = false,
    this.localeCode,
    this.currency = 'USD',
    this.firstWeekday = DateTime.monday,
    this.appLock = false,
    this.hideContent = false,
    this.lastBackup,
    this.journalMinutes,
    this.reviewMinutes,
    this.mutedTopics = const {},
    this.allDayReminderMinutes = 9 * 60,
    this.focusPlan = const FocusPlan(),
    this.dashboard = const DashboardLayout(),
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
      aura: enumOr('aura', Aura.values, defaults.aura),
      reducedEffects: map['reducedEffects'] == 'true',
      localeCode: (map['localeCode'] ?? '').isEmpty ? null : map['localeCode'],
      currency: map['currency'] ?? defaults.currency,
      firstWeekday: intOr('firstWeekday', defaults.firstWeekday).clamp(1, 7),
      appLock: map['appLock'] == 'true',
      hideContent: map['hideContent'] == 'true',
      lastBackup: Day.tryParse(map['lastBackup'] ?? ''),
      journalMinutes: minutesOf('journalMinutes', max: 1439),
      reviewMinutes: minutesOf('reviewMinutes', max: 1439),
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
      ),
      dashboard: dashboard,
    );
  }

  final bool onboarded;
  final String displayName;
  final ThemeChoice theme;
  final Aura aura;
  final bool reducedEffects;

  /// Null follows the device language.
  final String? localeCode;
  final String currency;

  /// The day weeks begin on, 1 for Monday.
  final int firstWeekday;

  /// Ask for fingerprint, face or phone PIN before showing anything.
  final bool appLock;

  /// Keep the app's content out of the list of recent apps.
  final bool hideContent;

  /// When a backup was last saved.
  final Day? lastBackup;

  /// When to be reminded of the journal, every day, and of the weekly review,
  /// on the last day of the week. Null is off.
  final int? journalMinutes;
  final int? reviewMinutes;
  final Set<ReminderTopic> mutedTopics;

  /// Reminder time for tasks without a due time.
  final int allDayReminderMinutes;
  final FocusPlan focusPlan;
  final DashboardLayout dashboard;

  Map<String, String> toMap() => {
    'onboarded': '$onboarded',
    'displayName': displayName,
    'theme': theme.name,
    'aura': aura.name,
    'reducedEffects': '$reducedEffects',
    'localeCode': localeCode ?? '',
    'currency': currency,
    'firstWeekday': '$firstWeekday',
    'appLock': '$appLock',
    'hideContent': '$hideContent',
    'lastBackup': lastBackup?.iso ?? '',
    'journalMinutes': '${journalMinutes ?? ''}',
    'reviewMinutes': '${reviewMinutes ?? ''}',
    'mutedTopics': [for (final t in mutedTopics) t.name].join(','),
    'allDayReminderMinutes': '$allDayReminderMinutes',
    'focusMinutes': '${focusPlan.focusMinutes}',
    'shortBreakMinutes': '${focusPlan.shortBreakMinutes}',
    'longBreakMinutes': '${focusPlan.longBreakMinutes}',
    'focusRounds': '${focusPlan.rounds}',
    'focusDailyGoal': '${focusPlan.dailyGoalMinutes}',
    'dashboard': dashboard.encode(),
  };

  AppSettings copyWith({
    bool? onboarded,
    String? displayName,
    ThemeChoice? theme,
    Aura? aura,
    bool? reducedEffects,
    String? Function()? localeCode,
    String? currency,
    int? firstWeekday,
    bool? appLock,
    bool? hideContent,
    Day? Function()? lastBackup,
    int? Function()? journalMinutes,
    int? Function()? reviewMinutes,
    Set<ReminderTopic>? mutedTopics,
    int? allDayReminderMinutes,
    FocusPlan? focusPlan,
    DashboardLayout? dashboard,
  }) => AppSettings(
    onboarded: onboarded ?? this.onboarded,
    displayName: displayName ?? this.displayName,
    theme: theme ?? this.theme,
    aura: aura ?? this.aura,
    reducedEffects: reducedEffects ?? this.reducedEffects,
    localeCode: localeCode == null ? this.localeCode : localeCode(),
    currency: currency ?? this.currency,
    firstWeekday: firstWeekday ?? this.firstWeekday,
    appLock: appLock ?? this.appLock,
    hideContent: hideContent ?? this.hideContent,
    lastBackup: lastBackup == null ? this.lastBackup : lastBackup(),
    journalMinutes: journalMinutes == null ? this.journalMinutes : journalMinutes(),
    reviewMinutes: reviewMinutes == null ? this.reviewMinutes : reviewMinutes(),
    mutedTopics: mutedTopics ?? this.mutedTopics,
    allDayReminderMinutes: allDayReminderMinutes ?? this.allDayReminderMinutes,
    focusPlan: focusPlan ?? this.focusPlan,
    dashboard: dashboard ?? this.dashboard,
  );
}

abstract interface class SettingsRepository {
  Stream<AppSettings> watch();
  Future<AppSettings> load();
  Future<void> save(AppSettings settings);
}
