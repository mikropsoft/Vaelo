import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/open_link.dart';
import '../domain/note_links.dart';

/// The web addresses in what is being written, each to be opened with a tap.
/// Inside of the text a tap only moves the cursor.
class NoteLinks extends StatefulWidget {
  const NoteLinks({super.key, required this.controllers});

  final List<TextEditingController> controllers;

  @override
  State<NoteLinks> createState() => _NoteLinksState();
}

class _NoteLinksState extends State<NoteLinks> {
  static const _most = 12;

  String _read = '';
  List<Uri> _links = const [];

  List<Uri> _find() {
    final text = [for (final controller in widget.controllers) controller.text].join('\n');
    if (text != _read) {
      _read = text;
      _links = [
        ...{for (final link in linksIn(text)) link.uri}.take(_most),
      ];
    }
    return _links;
  }

  static String _name(Uri uri) {
    final host = uri.host.startsWith('www.') ? uri.host.substring(4) : uri.host;
    final path = uri.path == '/' ? '' : uri.path;
    return '$host$path'.characters.take(40).string;
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(widget.controllers),
    builder: (context, _) {
      final links = _find();
      if (links.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 14),
        child: TextFieldTapRegion(
          child: Wrap(
            spacing: 8,
            children: [
              for (final uri in links)
                VChip(
                  label: _name(uri),
                  icon: VIcon.arrowUpRight,
                  onTap: () => openLink(context, uri),
                ),
            ],
          ),
        ),
      );
    },
  );
}
