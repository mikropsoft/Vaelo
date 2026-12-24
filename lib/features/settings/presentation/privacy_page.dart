import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final points = [
      (VIcon.home, l10n.privacyLocalTitle, l10n.privacyLocal),
      (VIcon.lock, l10n.privacyEncryptedTitle, l10n.privacyEncrypted),
      (VIcon.shield, l10n.privacyOfflineTitle, l10n.privacyOffline),
      (VIcon.bell, l10n.privacyRemindersTitle, l10n.privacyReminders),
      (VIcon.upload, l10n.privacyBackupTitle, l10n.privacyBackup),
    ];
    return VPage(
      title: l10n.privacyTitle,
      slivers: [
        PageBox(
          top: 4,
          bottom: 16,
          child: Text(l10n.privacyIntro, style: context.text.bodySoft),
        ),
        for (final (i, (icon, title, text)) in points.indexed)
          PageBox(
            bottom: 12,
            child: Entrance(
              index: i,
              child: GlassPanel(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconBadge(icon: icon, color: context.colors.accent),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FitText(title, maxLines: null, style: context.text.bodyStrong),
                          const SizedBox(height: 4),
                          FitText(text, maxLines: null, style: context.text.bodySoft),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
