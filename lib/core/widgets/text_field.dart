import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../theme/theme.dart';
import 'fit_text.dart';
import 'glass.dart';
import 'pressable.dart';

export 'package:flutter/services.dart' show TextCapitalization, TextInputAction;

/// A labelled input on glass with an animated focus rim and inline errors.
class VTextField extends StatefulWidget {
  const VTextField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.error,
    this.icon,
    this.suffix,
    this.minLines = 1,
    this.maxLines = 1,
    this.maxLength,
    this.autofocus = false,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.sentences,
    this.inputFormatters = const [],
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.style,
    this.obscured = false,
  });

  final TextEditingController controller;
  final String? label;
  final String? hint;
  final String? error;
  final VIcon? icon;
  final Widget? suffix;
  final int minLines;
  final int? maxLines;
  final int? maxLength;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter> inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;
  final TextStyle? style;

  /// Shows dots, and keeps keyboards from learning what is typed.
  final bool obscured;

  @override
  State<VTextField> createState() => _VTextFieldState();
}

class _VTextFieldState extends State<VTextField> {
  FocusNode? _ownNode;
  FocusNode get _node => widget.focusNode ?? (_ownNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _node.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void didUpdateWidget(VTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;
    (oldWidget.focusNode ?? _ownNode)?.removeListener(_refresh);
    _node.addListener(_refresh);
  }

  @override
  void dispose() {
    _node.removeListener(_refresh);
    _ownNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final hasError = widget.error != null;
    final focused = _node.hasFocus;
    final multiline = widget.maxLines != 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: ExcludeSemantics(
              child: FitText(widget.label!, maxLines: null, style: text.labelSoft),
            ),
          ),
        AnimatedContainer(
          duration: Motion.base,
          curve: Motion.ease,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Corner.field),
            color: focused ? colors.glassStrong : colors.glass,
            border: Border.all(
              color: hasError
                  ? colors.danger
                  : focused
                  ? colors.aura.end
                  : colors.hairline,
              width: focused || hasError ? 1.4 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: multiline
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              if (widget.icon != null)
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 14, top: multiline ? 15 : 0),
                  child: VIconView(
                    widget.icon!,
                    size: 20,
                    color: focused ? colors.accent : colors.inkFaint,
                  ),
                ),
              Expanded(
                child: VEditable(
                  controller: widget.controller,
                  focusNode: _node,
                  hint: widget.hint,
                  semanticLabel: widget.label ?? widget.hint,
                  style: widget.style ?? text.body,
                  minLines: widget.minLines,
                  maxLines: widget.maxLines,
                  autofocus: widget.autofocus,
                  obscured: widget.obscured,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  textCapitalization: widget.textCapitalization,
                  inputFormatters: [
                    if (widget.maxLength != null)
                      LengthLimitingTextInputFormatter(widget.maxLength),
                    ...widget.inputFormatters,
                  ],
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  padding: EdgeInsetsDirectional.fromSTEB(
                    widget.icon == null ? 16 : 11,
                    15,
                    16,
                    15,
                  ),
                ),
              ),
              ?widget.suffix,
            ],
          ),
        ),
        AnimatedSize(
          duration: Motion.base,
          curve: Motion.ease,
          alignment: AlignmentDirectional.topStart,
          child: hasError
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4, top: 7),
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      widget.error!,
                      style: text.caption.copyWith(color: colors.danger),
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

/// Bare text editing with Vaelo's own selection handles and menu.
class VEditable extends StatefulWidget {
  const VEditable({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.style,
    this.hint,
    this.semanticLabel,
    this.minLines = 1,
    this.maxLines = 1,
    this.autofocus = false,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.sentences,
    this.inputFormatters = const [],
    this.onChanged,
    this.onSubmitted,
    this.padding = EdgeInsets.zero,
    this.textAlign = TextAlign.start,
    this.obscured = false,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final TextStyle style;
  final String? hint;
  final String? semanticLabel;
  final int minLines;
  final int? maxLines;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter> inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final EdgeInsetsGeometry padding;
  final TextAlign textAlign;
  final bool obscured;

  @override
  State<VEditable> createState() => _VEditableState();
}

class _VEditableState extends State<VEditable>
    implements TextSelectionGestureDetectorBuilderDelegate {
  @override
  final GlobalKey<EditableTextState> editableTextKey = GlobalKey<EditableTextState>();

  @override
  bool get forcePressEnabled => false;

  @override
  bool get selectionEnabled => true;

  late final _gestures = TextSelectionGestureDetectorBuilder(delegate: this);
  bool _showHandles = false;

  void _onSelectionChanged(TextSelection selection, SelectionChangedCause? cause) {
    final show =
        _gestures.shouldShowSelectionToolbar &&
        cause != SelectionChangedCause.keyboard &&
        (cause == SelectionChangedCause.longPress ||
            cause == SelectionChangedCause.drag ||
            cause == SelectionChangedCause.doubleTap ||
            cause == SelectionChangedCause.tap && widget.controller.text.isNotEmpty);
    if (show != _showHandles) setState(() => _showHandles = show);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final multiline = widget.maxLines != 1;
    return _gestures.buildGestureDetector(
      behavior: HitTestBehavior.translucent,
      child: Semantics(
        label: widget.semanticLabel,
        textField: true,
        child: Padding(
          padding: widget.padding,
          child: Stack(
            children: [
              if (widget.hint != null)
                Positioned.fill(
                  child: ValueListenableBuilder(
                    valueListenable: widget.controller,
                    builder: (context, value, _) => ExcludeSemantics(
                      child: IgnorePointer(
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 90),
                          opacity: value.text.isEmpty ? 1 : 0,
                          child: Align(
                            alignment: switch (widget.textAlign) {
                              TextAlign.center => Alignment.center,
                              TextAlign.end => AlignmentDirectional.centerEnd,
                              _ when multiline => AlignmentDirectional.topStart,
                              _ => AlignmentDirectional.centerStart,
                            },
                            child: FitText(
                              widget.hint!,
                              maxLines: multiline ? null : 1,
                              textAlign: widget.textAlign,
                              style: widget.style.copyWith(color: colors.inkFaint),
                              // The same lines as the text that replaces it.
                              strutStyle: StrutStyle.fromTextStyle(
                                widget.style,
                                forceStrutHeight: true,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              EditableText(
                key: editableTextKey,
                controller: widget.controller,
                focusNode: widget.focusNode,
                style: widget.style,
                cursorColor: colors.aura.end,
                backgroundCursorColor: colors.inkFaint,
                selectionColor: colors.aura.end.withValues(alpha: 0.32),
                cursorWidth: 2.2,
                cursorRadius: const Radius.circular(2),
                keyboardAppearance: colors.brightness,
                minLines: multiline ? widget.minLines : null,
                maxLines: widget.maxLines,
                autofocus: widget.autofocus,
                obscureText: widget.obscured,
                autocorrect: !widget.obscured,
                enableSuggestions: !widget.obscured,
                textAlign: widget.textAlign,
                keyboardType:
                    widget.keyboardType ??
                    (multiline ? TextInputType.multiline : TextInputType.text),
                textInputAction: widget.textInputAction,
                textCapitalization: widget.textCapitalization,
                inputFormatters: widget.inputFormatters,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                rendererIgnoresPointer: true,
                enableInteractiveSelection: true,
                showSelectionHandles: _showHandles,
                onSelectionChanged: _onSelectionChanged,
                selectionControls: _handles,
                contextMenuBuilder: (context, state) => _SelectionMenu(state: state),
                scrollPadding: const EdgeInsets.all(72),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final _handles = _Handles();

class _Handles extends TextSelectionControls with TextSelectionHandleControls {
  static const _size = 20.0;

  @override
  Size getHandleSize(double textLineHeight) => const Size.square(_size);

  @override
  Offset getHandleAnchor(TextSelectionHandleType type, double textLineHeight) => switch (type) {
    TextSelectionHandleType.left => const Offset(_size, 0),
    TextSelectionHandleType.right => Offset.zero,
    TextSelectionHandleType.collapsed => const Offset(_size / 2, -3),
  };

  @override
  Widget buildHandle(
    BuildContext context,
    TextSelectionHandleType type,
    double textLineHeight, [
    VoidCallback? onTap,
  ]) {
    const round = Radius.circular(_size / 2);
    const sharp = Radius.circular(3);
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: VaeloTheme.of(context).colors.aura.end,
          borderRadius: BorderRadius.only(
            topLeft: type == TextSelectionHandleType.right ? sharp : round,
            topRight: type == TextSelectionHandleType.left ? sharp : round,
            bottomLeft: round,
            bottomRight: round,
          ),
        ),
        child: const SizedBox.square(dimension: _size),
      ),
    );
  }
}

class _SelectionMenu extends StatelessWidget {
  const _SelectionMenu({required this.state});

  final EditableTextState state;

  String? _label(BuildContext context, ContextMenuButtonItem item) {
    final words = WidgetsLocalizations.of(context);
    return switch (item.type) {
      ContextMenuButtonType.cut => words.cutButtonLabel,
      ContextMenuButtonType.copy => words.copyButtonLabel,
      ContextMenuButtonType.paste => words.pasteButtonLabel,
      ContextMenuButtonType.selectAll => words.selectAllButtonLabel,
      ContextMenuButtonType.custom => item.label,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final anchors = state.contextMenuAnchors;
    final top = MediaQuery.paddingOf(context).top;
    final above = anchors.primaryAnchor - const Offset(0, 10);
    final below = (anchors.secondaryAnchor ?? anchors.primaryAnchor) + const Offset(0, 24);
    final actions = [
      for (final item in state.contextMenuButtonItems)
        if (_label(context, item) case final label?) (label, item.onPressed),
    ];
    if (actions.isEmpty) return const SizedBox.shrink();

    return TextFieldTapRegion(
      child: CustomSingleChildLayout(
        delegate: TextSelectionToolbarLayoutDelegate(
          anchorAbove: above,
          anchorBelow: below,
          fitsAbove: above.dy > top + 56,
        ),
        child: GlassPanel(
          radius: 22,
          blur: true,
          fill: colors.sheet,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (label, onPressed) in actions)
                  Pressable(
                    onTap: onPressed,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                      child: Text(label, style: context.text.label),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
