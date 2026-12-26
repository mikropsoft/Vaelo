import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../theme/theme.dart';
import '../utils/typed_text.dart';
import 'controls.dart';
import 'fit_text.dart';
import 'glass.dart';
import 'pressable.dart';

/// Rows sharing one pane of glass, split by hairlines.
class FormGroup extends StatelessWidget {
  const FormGroup({super.key, required this.children, this.title});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (title != null)
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Semantics(header: true, child: Text(title!, style: context.text.labelSoft)),
        ),
      GlassPanel(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            for (final (index, child) in children.indexed) ...[
              if (index > 0)
                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  color: context.colors.hairline,
                ),
              child,
            ],
          ],
        ),
      ),
    ],
  );
}

class FormRow extends StatelessWidget {
  const FormRow({
    super.key,
    this.icon,
    this.iconColor,
    required this.label,
    this.detail,
    this.value,
    this.onTap,
    this.trailing,
    this.danger = false,
    this.search,
  });

  final VIcon? icon;
  final Color? iconColor;
  final String label;
  final String? detail;
  final String? value;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool danger;

  /// Its words stand out in the label and the detail.
  final TextSearch? search;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = context.text.bodyStrong.copyWith(
      fontWeight: FontWeight.w500,
      color: danger ? colors.danger : null,
    );
    final row = Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        18,
        trailing == null ? 15 : 7,
        16,
        trailing == null ? 15 : 7,
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            VIconView(
              icon!,
              size: 21,
              color: danger ? colors.danger : iconColor ?? colors.inkSoft,
            ),
            const SizedBox(width: 13),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SplitRow(
                  lineGap: 1,
                  start: FitText(label, maxLines: null, style: style, search: search),
                  end: value == null
                      ? null
                      : FitText.words(value!, maxLines: 2, style: context.text.labelSoft),
                ),
                if (detail != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: FitText(
                      detail!,
                      maxLines: null,
                      style: context.text.caption,
                      search: search,
                    ),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 10), trailing!],
          if (onTap != null && trailing == null) ...[
            const SizedBox(width: 6),
            VIconView(VIcon.forward, size: 16, color: colors.inkFaint),
          ],
        ],
      ),
    );
    if (onTap != null) return Pressable(onTap: onTap, scale: 0.985, child: row);
    // The whole row flips its switch. Screen readers use the switch itself.
    if (trailing case VSwitch(:final value, :final onChanged)) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: onChanged == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                onChanged(!value);
              },
        child: row,
      );
    }
    return row;
  }
}

/// A caption above a free-form control such as a color or icon picker.
class FormBlock extends StatelessWidget {
  const FormBlock({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsetsDirectional.only(start: 4, bottom: 9),
        child: Text(label, style: context.text.labelSoft),
      ),
      child,
    ],
  );
}
