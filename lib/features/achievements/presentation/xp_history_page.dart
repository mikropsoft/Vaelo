import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import 'achievements_page.dart';
import 'xp_tile.dart';

class XpHistoryPage extends ConsumerWidget {
  const XpHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final xp = ref.watch(xpProvider);
    final events = newestFirst(xp.value ?? const []);
    return VPage(
      title: l10n.achHistory,
      slivers: [
        if (events.isEmpty)
          PageBox(
            child: AsyncBody(
              value: xp,
              onRetry: () => ref.invalidate(xpProvider),
              builder: (context, _) => Text(l10n.achHistoryEmpty, style: context.text.bodySoft),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pageGutter(context) - 16),
            sliver: SliverList.builder(
              itemCount: events.length,
              itemBuilder: (context, i) => XpTile(event: events[i]),
            ),
          ),
      ],
    );
  }
}
