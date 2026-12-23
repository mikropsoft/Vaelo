import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/states.dart';

/// License texts by package, in alphabetical order.
final licensesProvider = FutureProvider<List<MapEntry<String, List<String>>>>((ref) async {
  final byPackage = <String, List<String>>{};
  await for (final entry in LicenseRegistry.licenses) {
    final text = entry.paragraphs.map((p) => p.text).join('\n\n');
    for (final package in entry.packages) {
      byPackage.putIfAbsent(package, () => []).add(text);
    }
  }
  return byPackage.entries.toList()
    ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));
});

class LicensesPage extends ConsumerWidget {
  const LicensesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final licenses = ref.watch(licensesProvider);
    final packages = licenses.value ?? const [];
    return VPage(
      title: l10n.aboutLicenses,
      slivers: [
        if (packages.isEmpty)
          PageBox(
            child: AsyncBody(value: licenses, builder: (_, _) => const SizedBox.shrink()),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
            sliver: SliverList.builder(
              itemCount: packages.length,
              itemBuilder: (context, i) {
                final MapEntry(key: name, value: texts) = packages[i];
                return Pressable(
                  scale: 0.985,
                  onTap: () => showVSheet<void>(
                    context,
                    builder: (context) => VSheet(
                      title: name,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final text in texts)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 28),
                              child: Text(text, style: context.text.caption),
                            ),
                        ],
                      ),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: context.colors.hairline)),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(name, style: context.text.bodyStrong)),
                        Text(
                          l10n.aboutLicensesCount(texts.length),
                          style: context.text.caption,
                        ),
                        const SizedBox(width: 8),
                        VIconView(VIcon.forward, size: 15, color: context.colors.inkFaint),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
