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

  ({String label, VIcon icon}) _topic(AppLocalizations l10n, ReminderTopic topic) =>
      switch (topic) {
        ReminderTopic.tasks => (label: l10n.notifTopicTasks, icon: VIcon.tasks),
        ReminderTopic.habits => (label: l10n.notifTopicHabits, icon: VIcon.habits),
        ReminderTopic.events => (label: l10n.notifTopicEvents, icon: VIcon.calendar),
        ReminderTopic.subscriptions => (
          label: l10n.notifTopicSubscriptions,
          icon: VIcon.repeat,
        ),
        ReminderTopic.focus => (label: l10n.notifTopicFocus, icon: VIcon.focus),
        ReminderTopic.budgets => (label: l10n.notifTopicBudgets, icon: VIcon.wallet),
      };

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
              for (final topic in ReminderTopic.values)
                () {
                  final info = _topic(l10n, topic);
                  final on = !settings.mutedTopics.contains(topic);
                  return FormRow(
                    icon: info.icon,
                    label: info.label,
                    trailing: VSwitch(
                      value: on,
                      label: info.label,
                      onChanged: (v) => update(
                        (s) => s.copyWith(
                          mutedTopics: v
                              ? ({...s.mutedTopics}..remove(topic))
                              : {...s.mutedTopics, topic},
                        ),
                      ),
                    ),
                  );
                }(),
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
