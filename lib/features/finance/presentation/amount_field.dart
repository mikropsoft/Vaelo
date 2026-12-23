import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/text_field.dart';

/// A large money input with the currency in front.
class AmountField extends StatefulWidget {
  const AmountField({
    super.key,
    required this.controller,
    required this.label,
    this.error,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final String label;
  final String? error;
  final bool autofocus;

  @override
  State<AmountField> createState() => _AmountFieldState();
}

class _AmountFieldState extends State<AmountField> {
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = context.text.hero.copyWith(fontSize: 38);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassPanel(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 20, 14),
          child: Row(
            children: [
              Text(
                context.fmt.currencySymbol,
                style: style.copyWith(color: context.colors.inkFaint, fontSize: 28),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: VEditable(
                  controller: widget.controller,
                  focusNode: _focus,
                  hint: '0',
                  semanticLabel: widget.label,
                  style: style,
                  autofocus: widget.autofocus,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    const DecimalFormatter(),
                    LengthLimitingTextInputFormatter(13),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (widget.error != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6, top: 6),
            child: Text(
              widget.error!,
              style: context.text.caption.copyWith(color: context.colors.danger),
            ),
          ),
      ],
    );
  }
}
