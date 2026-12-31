import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/domain/day.dart';
import '../core/providers/providers.dart';
import '../core/theme/theme.dart';
import '../core/widgets/curved.dart';
import '../features/achievements/presentation/achievements_page.dart';
import '../features/achievements/presentation/xp_history_page.dart';
import '../features/calendar/domain/agenda.dart';
import '../features/calendar/presentation/calendar_page.dart';
import '../features/categories/presentation/categories_page.dart';
import '../features/categories/presentation/tags_page.dart';
import '../features/dashboard/presentation/today_page.dart';
import '../features/finance/presentation/account_page.dart';
import '../features/finance/presentation/accounts_page.dart';
import '../features/finance/presentation/budgets_page.dart';
import '../features/finance/presentation/finance_history_page.dart';
import '../features/finance/presentation/finance_page.dart';
import '../features/finance/presentation/subscriptions_page.dart';
import '../features/focus/presentation/focus_history_page.dart';
import '../features/focus/presentation/focus_page.dart';
import '../features/focus/presentation/focus_session_page.dart';
import '../features/goals/presentation/goal_detail_page.dart';
import '../features/goals/presentation/goals_page.dart';
import '../features/habits/presentation/habit_archive_page.dart';
import '../features/habits/presentation/habit_detail_page.dart';
import '../features/habits/presentation/habits_page.dart';
import '../features/hub/presentation/hub_page.dart';
import '../features/journal/presentation/journal_entry_page.dart';
import '../features/journal/presentation/journal_page.dart';
import '../features/notes/domain/note.dart';
import '../features/notes/presentation/note_editor_page.dart';
import '../features/notes/presentation/notes_page.dart';
import '../features/onboarding/presentation/welcome_page.dart';
import '../features/review/presentation/review_page.dart';
import '../features/search/presentation/search_page.dart';
import '../features/settings/presentation/about_page.dart';
import '../features/settings/presentation/data_page.dart';
import '../features/settings/presentation/errors_page.dart';
import '../features/settings/presentation/licenses_page.dart';
import '../features/settings/presentation/notification_settings_page.dart';
import '../features/settings/presentation/privacy_page.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/statistics/presentation/statistics_page.dart';
import '../features/tasks/presentation/task_detail_page.dart';
import '../features/tasks/presentation/tasks_page.dart';
import '../features/timeline/presentation/timeline_page.dart';
import '../features/trash/presentation/trash_page.dart';
import 'shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final onboarded = ValueNotifier(ref.read(settingsProvider).onboarded);
  ref.listen(
    settingsProvider.select((s) => s.onboarded),
    (_, next) => onboarded.value = next,
    fireImmediately: true,
  );
  final router = GoRouter(
    refreshListenable: onboarded,
    redirect: (_, state) {
      final welcoming = state.matchedLocation == '/welcome';
      if (!onboarded.value) return welcoming ? null : '/welcome';
      return welcoming ? '/' : null;
    },
    onException: (_, _, router) => router.go('/'),
    routes: [
      _page('/welcome', (_) => const WelcomePage()),
      StatefulShellRoute(
        pageBuilder: (_, state, shell) => _glide(state, shell),
        navigatorContainerBuilder: (_, shell, branches) =>
            AppShell(shell: shell, branches: branches),
        branches: [
          _tab('/', const TodayPage()),
          _tab('/tasks', const TasksPage()),
          _tab('/habits', const HabitsPage()),
          _tab('/spaces', const HubPage()),
        ],
      ),
      _page('/tasks/:id(\\d+)', (state) => TaskDetailPage(id: _id(state))),
      _page('/habits/archive', (_) => const HabitArchivePage()),
      _page('/habits/:id(\\d+)', (state) => HabitDetailPage(id: _id(state))),
      _page('/goals', (_) => const GoalsPage()),
      _page('/goals/:id(\\d+)', (state) => GoalDetailPage(id: _id(state))),
      _page('/notes', (_) => const NotesPage()),
      _page(
        '/notes/new',
        (state) => NoteEditorPage(
          kind: state.uri.queryParameters['kind'] == 'checklist'
              ? NoteKind.checklist
              : NoteKind.text,
        ),
      ),
      _page('/notes/:id(\\d+)', (state) => NoteEditorPage(id: _id(state))),
      _page('/finance', (_) => const FinancePage()),
      _page('/finance/history', (_) => const FinanceHistoryPage()),
      _page('/finance/budgets', (_) => const BudgetsPage()),
      _page('/finance/subscriptions', (_) => const SubscriptionsPage()),
      _page('/finance/accounts', (_) => const AccountsPage()),
      _page('/finance/accounts/:id(\\d+)', (state) => AccountPage(id: _id(state))),
      _page(
        '/calendar',
        (state) => CalendarPage(
          day: _day(state.uri.queryParameters['day']),
          view: CalendarView.values.asNameMap()[state.uri.queryParameters['view']],
        ),
      ),
      _page(
        '/focus',
        (state) => FocusPage(
          aim: (
            taskId: int.tryParse(state.uri.queryParameters['task'] ?? ''),
            habitId: int.tryParse(state.uri.queryParameters['habit'] ?? ''),
          ),
        ),
      ),
      _page('/focus/session', (_) => const FocusSessionPage()),
      _page('/focus/history', (_) => const FocusHistoryPage()),
      _page('/journal', (_) => const JournalPage()),
      GoRoute(
        path: '/journal/:day',
        redirect: (_, state) => _day(state.pathParameters['day']) == null ? '/journal' : null,
        pageBuilder: (_, state) =>
            _glide(state, JournalEntryPage(day: _day(state.pathParameters['day'])!)),
      ),
      _page('/review', (state) => ReviewPage(week: _day(state.uri.queryParameters['week']))),
      _page('/achievements', (_) => const AchievementsPage()),
      _page('/achievements/history', (_) => const XpHistoryPage()),
      _page('/timeline', (_) => const TimelinePage()),
      _page('/statistics', (_) => const StatisticsPage()),
      _page('/categories', (_) => const CategoriesPage()),
      _page('/categories/tags', (_) => const TagsPage()),
      _page('/search', (_) => const SearchPage()),
      _page('/settings', (_) => const SettingsPage()),
      _page('/settings/notifications', (_) => const NotificationSettingsPage()),
      _page('/settings/data', (_) => const DataPage()),
      _page('/settings/trash', (_) => const TrashPage()),
      _page('/settings/privacy', (_) => const PrivacyPage()),
      _page('/settings/about', (_) => const AboutPage()),
      _page('/settings/errors', (_) => const ErrorsPage()),
      _page('/settings/licenses', (_) => const LicensesPage()),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    onboarded.dispose();
  });
  return router;
});

/// Where the four tabs are. Each exists only once, so it is gone to and never
/// put on top of what is open.
const _tabs = {'/', '/tasks', '/habits', '/spaces'};

extension OpenRoute on GoRouter {
  void open(String route) {
    if (_tabs.contains(route)) return go(route);
    if (state.uri.toString() != route) unawaited(push(route));
  }
}

int _id(GoRouterState state) => int.parse(state.pathParameters['id']!);

Day? _day(String? iso) => iso == null ? null : Day.tryParse(iso);

StatefulShellBranch _tab(String path, Widget page) => StatefulShellBranch(
  routes: [
    GoRoute(
      path: path,
      pageBuilder: (_, state) => NoTransitionPage(key: state.pageKey, child: page),
    ),
  ],
);

GoRoute _page(String path, Widget Function(GoRouterState state) build) =>
    GoRoute(path: path, pageBuilder: (_, state) => _glide(state, build(state)));

final _rise = Tween(begin: const Offset(0, 0.055), end: Offset.zero);
final _stepBack = Tween<double>(begin: 1, end: 0.965).chain(CurveTween(curve: Motion.ease));

/// A new screen rises softly into focus while the one below steps back.
CustomTransitionPage<void> _glide(GoRouterState state, Widget child) => CustomTransitionPage(
  key: state.pageKey,
  child: child,
  transitionDuration: const Duration(milliseconds: 380),
  reverseTransitionDuration: const Duration(milliseconds: 260),
  transitionsBuilder: (context, animation, secondary, child) {
    if (context.stillMotion) return child;
    return Curved(
      parent: animation,
      curve: Motion.ease,
      reverseCurve: Curves.easeIn,
      builder: (enter) => FadeTransition(
        opacity: enter,
        child: SlideTransition(
          position: _rise.animate(enter),
          child: ScaleTransition(scale: _stepBack.animate(secondary), child: child),
        ),
      ),
    );
  },
);
