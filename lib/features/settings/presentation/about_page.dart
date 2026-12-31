import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/vaelo_mark.dart';
import 'credits_card.dart';

final packageInfoProvider = FutureProvider<PackageInfo>((ref) => PackageInfo.fromPlatform());

class AboutPage extends ConsumerWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final info = ref.watch(packageInfoProvider).value;
    return VPage(
      title: l10n.aboutTitle,
      slivers: [
        PageBox(
          top: 10,
          child: Entrance(
            child: Column(
              children: [
                const VaeloMark(size: 104),
                const SizedBox(height: 18),
                Text(l10n.appName, style: context.text.display),
                const SizedBox(height: 2),
                Text(l10n.aboutTagline, style: context.text.bodySoft),
                const SizedBox(height: 8),
                Text(
                  info == null ? '' : l10n.aboutVersion(info.version, info.buildNumber),
                  style: context.text.captionFaint,
                ),
              ],
            ),
          ),
        ),
        PageBox(
          top: 24,
          child: Entrance(
            index: 1,
            child: Text(
              l10n.aboutDescription,
              textAlign: TextAlign.center,
              style: context.text.bodySoft,
            ),
          ),
        ),
        const PageBox(top: 26, child: Entrance(index: 2, child: CreditsCard())),
        PageBox(
          top: 18,
          child: Entrance(
            index: 3,
            child: FormGroup(
              children: [
                FormRow(
                  icon: VIcon.lock,
                  label: l10n.aboutPrivacy,
                  onTap: () => context.push('/settings/privacy'),
                ),
                FormRow(
                  icon: VIcon.code,
                  label: l10n.aboutLicenses,
                  onTap: () => context.push('/settings/licenses'),
                ),
                FormRow(
                  icon: VIcon.alert,
                  label: l10n.errorsTitle,
                  onTap: () => context.push('/settings/errors'),
                ),
              ],
            ),
          ),
        ),
        PageBox(
          top: 18,
          child: Text(
            l10n.aboutSource,
            textAlign: TextAlign.center,
            style: context.text.captionFaint,
          ),
        ),
      ],
    );
  }
}
