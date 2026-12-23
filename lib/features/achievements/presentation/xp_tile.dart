import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../domain/experience.dart';
import 'achievement_labels.dart';

class XpTile extends ConsumerWidget {
  const XpTile({super.key, required this.event});

  final XpEvent event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final source = xpSource(l10n, event.source);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      child: Row(
        children: [
          IconBadge(icon: source.icon, color: context.colors.hue(source.hue), size: 38),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FitText(source.label, maxLines: null, style: context.text.bodyStrong),
                Text(
                  [
                    context.fmt.relative(event.day, ref.watch(todayProvider)),
                    context.fmt.timeOf(event.createdAt),
                  ].join('  ·  '),
                  style: context.text.caption,
                ),
              ],
            ),
          ),
          Text(
            l10n.achReward('${event.amount}'),
            style: context.text.label.copyWith(color: context.colors.accent),
          ),
        ],
      ),
    );
  }
}
