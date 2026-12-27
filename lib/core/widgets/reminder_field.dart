import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

/// Chooses how long before the moment to be reminded.
class ReminderField extends ConsumerWidget {
  const ReminderField({super.key, required this.offset, required this.onChanged});

  final int? offset;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) => FormRow(
    icon: VIcon.bell,
    label: context.l10n.reminderField,
    value: reminderLabel(context.l10n, offset),
    onTap: () async {
      final picked = await pickOption<int?>(
        context,
        title: context.l10n.reminderField,
        selected: offset,
        options: [
          for (final choice in const [null, ..._offsets])
            PickOption(choice, reminderLabel(context.l10n, choice)),
        ],
      );
      if (picked == null || !context.mounted) return;
      if (picked.value != null && !await ensureNotifications(context, ref)) return;
      onChanged(picked.value);
    },
  );
}

/// Chooses several moments to be reminded, up to [most].
class RemindersField extends ConsumerWidget {
  const RemindersField({
    super.key,
    required this.offsets,
    required this.most,
    required this.onChanged,
  });

  final List<int> offsets;
  final int most;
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
        most: most,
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
