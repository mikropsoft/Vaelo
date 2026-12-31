import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/error_log.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import 'about_page.dart';

/// What went wrong on this phone. Vaelo sends nothing, so the list only leaves
/// it if the user saves it and passes it on.
class ErrorsPage extends ConsumerStatefulWidget {
  const ErrorsPage({super.key});

  @override
  ConsumerState<ErrorsPage> createState() => _ErrorsPageState();
}

class _ErrorsPageState extends ConsumerState<ErrorsPage> {
  late List<Trouble> _all = errorLog.all();

  Future<void> _save() => guarded(context, context.l10n.dataErrorSave, () async {
    final l10n = context.l10n;
    final info = await ref.read(packageInfoProvider.future);
    final saved = await ref
        .read(fileStoreProvider)
        .save(
          'vaelo-errors-${ref.read(todayProvider).iso}.txt',
          utf8.encode(errorReport(_all, version: '${info.version}+${info.buildNumber}')),
          mimeType: 'text/plain',
        );
    if (saved && mounted) Toasts.show(context, l10n.dataExportSaved);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return VPage(
      title: l10n.errorsTitle,
      slivers: [
        if (_all.isEmpty)
          PageBox(
            child: EmptyState(
              icon: VIcon.shield,
              title: l10n.errorsEmptyTitle,
              message: l10n.errorsEmptyMessage,
            ),
          )
        else ...[
          PageBox(
            top: 4,
            bottom: 16,
            child: Text(l10n.errorsNote, style: context.text.bodySoft),
          ),
          PageBox(
            bottom: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                VButton(label: l10n.notesSaveAs, icon: VIcon.download, onTap: _save),
                const SizedBox(height: 10),
                VButton(
                  label: l10n.errorsClear,
                  icon: VIcon.trash,
                  kind: ButtonKind.glass,
                  onTap: () => setState(() {
                    errorLog.clear();
                    _all = const [];
                  }),
                ),
              ],
            ),
          ),
          for (final trouble in _all)
            PageBox(
              bottom: 10,
              child: GlassPanel(
                shadow: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${fmt.date(Day.of(trouble.at))}  ·  '
                      '${fmt.time(trouble.at.hour * 60 + trouble.at.minute)}',
                      style: context.text.caption,
                    ),
                    const SizedBox(height: 4),
                    // From the code, so always in English.
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        [trouble.what, ?trouble.during, ...trouble.where.take(3)].join('\n'),
                        style: context.text.captionFaint,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}
