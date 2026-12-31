import 'dart:math';
import 'dart:ui' show Brightness;

import '../core/domain/data_snapshot.dart';
import '../core/domain/day.dart';
import '../core/l10n/formats.dart';
import '../core/notifications/planned_reminder.dart';
import '../core/providers/category_lookup.dart' show categoryLabel;
import '../core/system/system_bridge.dart' show AppEntry;
import '../core/theme/colors.dart';
import '../features/calendar/domain/agenda.dart';
import '../features/calendar/domain/calendar_event.dart';
import '../features/categories/domain/category.dart';
import '../features/dashboard/domain/today_overview.dart';
import '../features/dashboard/presentation/create_sheet.dart' show quickEntry;
import '../features/finance/domain/finance_summary.dart';
import '../features/settings/domain/app_settings.dart';
import '../features/tasks/domain/task.dart';

/// What the widgets on the home screen show in the next days, as VaeloWidget.kt
/// reads it.
class WidgetContent {
  WidgetContent(
    this.data, {
    required this.categories,
    required this.now,
    required this.formats,
    required this.settings,
  });

  static const _days = 7;
  static const _lines = 8;

  final DataSnapshot data;
  final Map<int, Category> categories;
  final DateTime now;
  final Formats formats;
  final AppSettings settings;

  late final _l10n = formats.l10n;
  late final _today = TodayOverview(data, now);

  /// Anyone who holds the phone can read a widget. It then only says how much
  /// there is to do, and not what.
  late final bool _hidden = settings.appLock || settings.hideTitles;

  Map<String, Object?> toJson() => {
    'look': {'light': _colors(Brightness.light), 'dark': _colors(Brightness.dark)},
    'entries': {
      for (final entry in AppEntry.values)
        if (entry.starts) entry.name: quickEntry(entry, _l10n).label,
    },
    'stale': _l10n.widgetStale,
    'days': {
      for (var offset = 0; offset < _days; offset++)
        data.today.addDays(offset).iso: _page(data.today.addDays(offset)),
    },
  };

  /// The colors while the phone is in [mode]. The app may always be light or
  /// always dark.
  Map<String, int> _colors(Brightness mode) {
    final brightness = switch (settings.theme) {
      ThemeChoice.system => mode,
      ThemeChoice.light => Brightness.light,
      ThemeChoice.dark => Brightness.dark,
    };
    final colors = VaeloColors.resolve(
      brightness,
      settings.aura,
      pureBlack: settings.pureBlack,
    );
    return {
      'surface': switch (brightness) {
        Brightness.light => 0xFFFFFDFB,
        Brightness.dark => settings.pureBlack ? 0xFF000000 : 0xFF151B24,
      },
      'ink': colors.ink.toARGB32(),
      'soft': colors.inkSoft.toARGB32(),
      'line': colors.inkFaint.toARGB32(),
      'accent': colors.aura.accentInk.toARGB32(),
      'late': colors.danger.toARGB32(),
    };
  }

  Map<String, Object?> _page(Day day) {
    final open = stillToDo(data, day, now);
    final planned = day == data.today ? _today.plannedCount : 0;
    return {
      'title': formats.weekdayDate(day),
      if (planned > 0) 'count': '${_today.doneCount}/$planned',
      if (open.isEmpty)
        'message': planned > 0 ? _l10n.widgetAllDone : _l10n.widgetFree
      else if (_hidden)
        'message': _l10n.widgetOpenCount(open.length)
      else
        'items': [
          for (final item in open.take(_lines))
            {
              ..._when(item, day),
              'title': _title(item, day),
              'route': ?_route(item),
              ..._tap(item, day),
            },
        ],
      'habits': _habits(day),
      'events': _events(day),
      'budget': _budget(day),
    };
  }

  /// The widget with the habits keeps showing those that are done, below what
  /// is still open.
  Map<String, Object?> _habits(Day day) {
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
      'title': _l10n.navHabits,
      if (habits.isNotEmpty) 'count': '${done.length}/${habits.length}',
      if (habits.isEmpty)
        'message': _l10n.widgetFree
      else if (_hidden)
        'message': open.isEmpty ? _l10n.widgetAllDone : _l10n.widgetOpenCount(open.length)
      else
        'items': [
          for (final item in open.take(_lines))
            {'title': _title(item, day), 'route': ?_route(item), ..._tap(item, day)},
          for (final item in done.take(max(0, _lines - open.length)))
            {'title': _title(item, day), 'route': ?_route(item), 'done': true},
        ],
    };
  }

  /// What comes next in the calendar, as it is on the morning of [day].
  Map<String, Object?> _events(Day day) {
    final next = upcomingEvents(data.events, day == data.today ? now : day.at(0));
    return {
      'title': _l10n.moduleCalendar,
      if (next.isEmpty)
        'message': _l10n.widgetFree
      else if (_hidden)
        'message': _l10n.notifyHidden
      else
        'items': [
          for (final date in next.take(_lines))
            {
              'time': _start(date, day),
              'title': date.event.title,
              'route': _dayRoute(date.startDay),
            },
        ],
    };
  }

  String _start(EventDate date, Day day) {
    final time = switch (date.event.startMinutes) {
      final minutes? when !date.startDay.isBefore(day) => formats.time(minutes),
      _ => null,
    };
    if (!date.startDay.isAfter(day)) return time ?? _l10n.dayToday;
    return [formats.relative(date.startDay, day), ?time].join(' ');
  }

  /// The budgets of the month that [day] is in, the fullest first.
  Map<String, Object?> _budget(Day day) {
    final budgets = _budgets[data.moneyMonths.monthOf(day)] ??= _budgetsOf(
      data.moneyMonths.monthOf(day),
    );
    return {
      'title': _l10n.financeBudgets,
      if (budgets.isEmpty)
        'message': _l10n.financeBudgetsEmpty
      else if (_hidden)
        'message': _l10n.notifyHidden
      else
        'items': [
          for (final status in budgets.take(_lines))
            {
              'title': switch (categories[status.budget.categoryId]) {
                null => _l10n.financeOverallBudget,
                final category => categoryLabel(_l10n, category),
              },
              'time': status.remaining < 0
                  ? _l10n.financeBudgetOver(formats.money(-status.remaining))
                  : _l10n.financeBudgetLeft(formats.money(status.remaining)),
              'used': (status.ratio * 100).round().clamp(0, 100),
              if (status.remaining < 0) 'late': true,
              'route': '/finance/budgets',
            },
        ],
    };
  }

  final _budgets = <Day, List<BudgetStatus>>{};

  List<BudgetStatus> _budgetsOf(Day month) => budgetStatuses(
    FinanceSummary(range: data.moneyMonths.of(month), entries: data.entries),
    budgets: data.budgets,
    entries: data.entries,
    months: data.moneyMonths,
  )..sort((a, b) => b.ratio.compareTo(a.ratio));

  Map<String, Object?> _when(AgendaItem item, Day day) {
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

  /// Where a tap on the line leads.
  static String? _route(AgendaItem item) => switch (item) {
    TaskAgenda(:final item) => '/tasks/${item.id}',
    HabitAgenda(:final progress) => '/habits/${progress.habit.id}',
    EventAgenda(:final date) => _dayRoute(date.startDay),
    _ => null,
  };

  static String _dayRoute(Day day) => '/calendar?day=${day.iso}';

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
