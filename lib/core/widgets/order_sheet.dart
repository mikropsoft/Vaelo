import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'buttons.dart';
import 'glass.dart';
import 'overlays.dart';

/// Lets the user drag [items] into another order. [onOrder] gets all of them
/// after every move.
Future<void> showOrderSheet<T>(
  BuildContext context, {
  required List<T> items,
  required ({VIcon icon, Color color, String label}) Function(BuildContext context, T item)
  look,
  required ValueChanged<List<T>> onOrder,
}) => showVSheet<void>(
  context,
  builder: (context) => _OrderSheet<T>(items: items, look: look, onOrder: onOrder),
);

class _OrderSheet<T> extends StatefulWidget {
  const _OrderSheet({required this.items, required this.look, required this.onOrder});

  final List<T> items;
  final ({VIcon icon, Color color, String label}) Function(BuildContext context, T item) look;
  final ValueChanged<List<T>> onOrder;

  @override
  State<_OrderSheet<T>> createState() => _OrderSheetState<T>();
}

class _OrderSheetState<T> extends State<_OrderSheet<T>> {
  late final _items = [...widget.items];

  void _move(int from, int to) {
    setState(() => _items.insert(to, _items.removeAt(from)));
    widget.onOrder([..._items]);
  }

  @override
  Widget build(BuildContext context) => VSheet(
    title: context.l10n.habitsReorder,
    scrollable: false,
    footer: VButton(
      label: context.l10n.commonDone,
      expand: true,
      onTap: () => Navigator.of(context).pop(),
    ),
    child: ReorderableList(
      shrinkWrap: true,
      itemCount: _items.length,
      onReorderItem: _move,
      itemBuilder: (context, i) {
        final (:icon, :color, :label) = widget.look(context, _items[i]);
        return Padding(
          key: ObjectKey(_items[i]),
          padding: const EdgeInsets.only(bottom: 8),
          child: ReorderableDragStartListener(
            index: i,
            child: GlassPanel(
              radius: 20,
              shadow: false,
              padding: const EdgeInsetsDirectional.fromSTEB(17, 13, 16, 13),
              child: Row(
                children: [
                  VIconView(VIcon.grip, size: 20, color: context.colors.inkFaint),
                  const SizedBox(width: 14),
                  VIconView(icon, size: 20, color: color),
                  const SizedBox(width: 12),
                  Expanded(child: Text(label, style: context.text.label)),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
