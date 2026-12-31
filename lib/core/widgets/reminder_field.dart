import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/reminders.dart';
import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../providers/providers.dart';
import 'form.dart';
import 'overlays.dart';
import 'pickers.dart';

/// Makes sure Android lets the app notify, asking in context if needed.
Future<bool> ensureNotifications(BuildContext context, WidgetRef ref) async {
  final gateway = ref.read(notificationGatewayProvider);
  if (await gateway.isAllowed()) return true;
  if (!context.mounted) return false;
  final l10n = context.l10n;
  final agreed = await confirmAction(
    context,
    title: l10n.reminderPermissionTitle,
    message: l10n.reminderPermissionMessage,
    confirmLabel: l10n.reminderPermissionAllow,
    icon: VIcon.bell,
    destructive: false,
  );
  if (!agreed) return false;
  if (await gateway.requestPermission()) return true;
  if (context.mounted) {
    Toasts.show(
      context,
      l10n.reminderBlocked,
      icon: VIcon.bell,
      actionLabel: l10n.reminderOpenSettings,
      onAction: gateway.openSystemSettings,
    );
  }
  return false;
}

String reminderLabel(AppLocalizations l10n, int? offset) => switch (offset) {
  null => l10n.reminderNone,
  0 => l10n.reminderAtTime,
  < 60 => l10n.reminderMinutesBefore(offset),
  < 1440 => l10n.reminderHoursBefore(offset ~/ 60),
  _ => l10n.reminderDaysBefore(offset ~/ 1440),
};

/// Every one of [offsets] in words, or only the first and how many more there
/// are if [short].
String remindersLabel(Formats fmt, List<int> offsets, {bool short = false}) {
  if (offsets.isEmpty) return reminderLabel(fmt.l10n, null);
  final labels = [for (final offset in offsets) reminderLabel(fmt.l10n, offset)];
  return short && labels.length > 2
      ? [labels.first, fmt.l10n.reviewMore(labels.length - 1)].join(fmt.comma)
      : labels.join(fmt.comma);
}

/// The minutes before the moment that are offered.
const _offsets = [0, 5, 15, 30, 60, 120, 1440, 2880, 10080];

/// Chooses the times of the day to be reminded, up to [mostReminders].
class ReminderTimesField extends ConsumerWidget {
  const ReminderTimesField({
    super.key,
    required this.label,
    required this.times,
    required this.onChanged,
  });

  final String label;

  /// In minutes after midnight.
  final List<int> times;
  final ValueChanged<List<int>> onChanged;

  Future<void> _change(BuildContext context, WidgetRef ref) async {
    final fmt = context.fmt;
    int? old;
    if (times.isNotEmpty) {
      const another = -1;
      final picked = await pickOption<int>(
        context,
        title: label,
        options: [
          for (final time in times) PickOption(time, fmt.time(time), icon: VIcon.clock),
          if (times.length < mostReminders)
            PickOption(another, context.l10n.reminderAdd, icon: VIcon.plus),
        ],
      );
      if (picked == null || !context.mounted) return;
      if (picked.value != another) old = picked.value;
    }
    final time = await pickTime(context, initial: old, title: label, clearable: old != null);
    if (time == null || !context.mounted) return;
    if (time.value != null && !await ensureNotifications(context, ref)) return;
    onChanged(
      {
        for (final other in times)
          if (other != old) other,
        ?time.value,
      }.toList()..sort(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => FormRow(
    icon: VIcon.bell,
    label: label,
    value: times.isEmpty
        ? context.l10n.commonOff
        : [for (final time in times) context.fmt.time(time)].join(context.fmt.comma),
    onTap: () => _change(context, ref),
  );
}

/// Chooses how long before the moment to be reminded, up to [mostReminders]
/// times.
class RemindersField extends ConsumerWidget {
  const RemindersField({super.key, required this.offsets, required this.onChanged});

  final List<int> offsets;
  final ValueChanged<List<int>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) => FormRow(
    icon: VIcon.bell,
    label: context.l10n.reminderField,
    value: remindersLabel(context.fmt, offsets, short: true),
    onTap: () async {
      final picked = await pickOptions<int>(
        context,
        title: context.l10n.reminderField,
        most: mostReminders,
        selected: {...offsets},
        options: [
          for (final choice in {..._offsets, ...offsets}.toList()..sort())
            PickOption(choice, reminderLabel(context.l10n, choice)),
        ],
      );
      if (picked == null || !context.mounted) return;
      if (picked.isNotEmpty && !await ensureNotifications(context, ref)) return;
      onChanged(picked.toList()..sort());
    },
  );
}
