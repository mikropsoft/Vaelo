import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/reminder_field.dart';
import '../domain/app_settings.dart';

class NotificationSettingsPage extends ConsumerStatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  ConsumerState<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends ConsumerState<NotificationSettingsPage> {
  AppLifecycleListener? _lifecycle;
  bool? _allowed;
  bool _exact = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refresh);
    _refresh();
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final gateway = ref.read(notificationGatewayProvider);
    final allowed = await gateway.isAllowed();
    final exact = await gateway.canScheduleExact();
    if (!mounted) return;
    if (_allowed != null && exact != _exact) ref.read(reminderSyncProvider).invalidate();
    setState(() {
      _allowed = allowed;
      _exact = exact;
    });
  }

  Future<void> _allow() async {
    final gateway = ref.read(notificationGatewayProvider);
    if (!await gateway.requestPermission()) await gateway.openSystemSettings();
    if (!mounted) return;
    await _refresh();
    if (mounted) ref.read(reminderSyncProvider).invalidate();
  }

  /// Topics that are on unless they are switched off. The others have a time of
  /// their own instead.
  static List<(ReminderTopic, String, VIcon, String?)> _topics(AppLocalizations l10n) => [
    (ReminderTopic.tasks, l10n.notifTopicTasks, VIcon.tasks, null),
    (ReminderTopic.habits, l10n.notifTopicHabits, VIcon.habits, null),
    (ReminderTopic.events, l10n.notifTopicEvents, VIcon.calendar, null),
    (ReminderTopic.goals, l10n.notifTopicGoals, VIcon.goals, null),
    (ReminderTopic.subscriptions, l10n.notifTopicSubscriptions, VIcon.repeat, null),
    (ReminderTopic.focus, l10n.notifTopicFocus, VIcon.focus, null),
    (ReminderTopic.budgets, l10n.notifTopicBudgets, VIcon.wallet, null),
    (ReminderTopic.backup, l10n.dataBackup, VIcon.shield, l10n.notifBackupDetail),
  ];

  /// Null in the picker switches the reminder off.
  Future<void> _pickTime(
    int? current,
    int suggestion,
    AppSettings Function(AppSettings settings, int? minutes) change,
  ) async {
    final update = ref.read(updateSettingsProvider);
    final picked = await pickTime(
      context,
      initial: current ?? suggestion,
      clearable: current != null,
    );
    if (picked == null || !mounted) return;
    if (picked.value != null && !await ensureNotifications(context, ref)) return;
    await update((s) => change(s, picked.value));
  }

  Future<void> _pickSnooze() async {
    final fmt = context.fmt;
    final update = ref.read(updateSettingsProvider);
    final picked = await pickOption<int>(
      context,
      title: context.l10n.notifSnooze,
      selected: ref.read(settingsProvider).snoozeMinutes,
      options: [
        for (final minutes in AppSettings.snoozeChoices)
          PickOption(minutes, fmt.duration(minutes)),
      ],
    );
    if (picked?.value case final minutes?) {
      await update((s) => s.copyWith(snoozeMinutes: minutes));
    }
  }

  String _timeOr(int? minutes) =>
      minutes == null ? context.l10n.settingsNotificationsOff : context.fmt.time(minutes);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = ref.watch(settingsProvider);
    final update = ref.read(updateSettingsProvider);
    return VPage(
      title: l10n.notifTitle,
      slivers: [
        if (_allowed == false)
          PageBox(
            top: 4,
            bottom: 14,
            child: GlassPanel(
              tint: context.colors.warning,
              child: Row(
                children: [
                  IconBadge(icon: VIcon.bell, color: context.colors.warning),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.notifBlockedTitle, style: context.text.bodyStrong),
                        Text(l10n.notifBlockedMessage, style: context.text.caption),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  VButton(label: l10n.notifAllow, compact: true, onTap: _allow),
                ],
              ),
            ),
          ),
        PageBox(
          top: 4,
          child: FormGroup(
            title: l10n.notifTopics,
            children: [
              for (final (topic, label, icon, detail) in _topics(l10n))
                FormRow(
                  icon: icon,
                  label: label,
                  detail: detail,
                  trailing: VSwitch(
                    value: !settings.mutedTopics.contains(topic),
                    label: label,
                    onChanged: (v) => update(
                      (s) => s.copyWith(
                        mutedTopics: v
                            ? ({...s.mutedTopics}..remove(topic))
                            : {...s.mutedTopics, topic},
                      ),
                    ),
                  ),
                ),
              FormRow(
                icon: VIcon.today,
                label: l10n.notifSummary,
                detail: l10n.notifSummaryDetail,
                value: _timeOr(settings.summaryMinutes),
                onTap: () => _pickTime(
                  settings.summaryMinutes,
                  8 * 60,
                  (s, minutes) => s.copyWith(summaryMinutes: () => minutes),
                ),
              ),
              FormRow(
                icon: VIcon.journal,
                label: l10n.moduleJournal,
                detail: l10n.notifJournalDetail,
                value: _timeOr(settings.journalMinutes),
                onTap: () => _pickTime(
                  settings.journalMinutes,
                  21 * 60,
                  (s, minutes) => s.copyWith(journalMinutes: () => minutes),
                ),
              ),
              FormRow(
                icon: VIcon.review,
                label: l10n.moduleReview,
                detail: l10n.notifReviewDetail,
                value: _timeOr(settings.reviewMinutes),
                onTap: () => _pickTime(
                  settings.reviewMinutes,
                  18 * 60,
                  (s, minutes) => s.copyWith(reviewMinutes: () => minutes),
                ),
              ),
            ],
          ),
        ),
        PageBox(
          top: 18,
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.sun,
                label: l10n.notifAllDay,
                detail: l10n.notifAllDayDetail,
                value: context.fmt.time(settings.allDayReminderMinutes),
                onTap: () async {
                  final picked = await pickTime(
                    context,
                    initial: settings.allDayReminderMinutes,
                  );
                  if (picked?.value case final minutes?) {
                    await update((s) => s.copyWith(allDayReminderMinutes: minutes));
                  }
                },
              ),
              FormRow(
                icon: VIcon.repeat,
                label: l10n.notifSnooze,
                detail: l10n.notifSnoozeDetail,
                value: context.fmt.duration(settings.snoozeMinutes),
                onTap: _pickSnooze,
              ),
              FormRow(
                icon: VIcon.clock,
                label: l10n.notifExact,
                detail: _exact ? l10n.notifExactOn : l10n.notifExactOff,
                value: _exact ? l10n.settingsNotificationsOn : l10n.settingsNotificationsOff,
                onTap: _exact
                    ? null
                    : () => ref.read(notificationGatewayProvider).requestExact(),
              ),
            ],
          ),
        ),
        PageBox(top: 16, child: Text(l10n.notifLocal, style: context.text.captionFaint)),
      ],
    );
  }
}
