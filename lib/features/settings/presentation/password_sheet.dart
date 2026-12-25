import 'package:flutter/widgets.dart';

import '../../../core/database/sealed_backup.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/text_field.dart';

/// How a new backup should be saved. Null after backing out; an empty text
/// stands for no password.
Future<String?> choosePassword(BuildContext context, {String? title}) => showVSheet<String>(
  context,
  builder: (context) => _PasswordSheet(creating: true, title: title),
);

/// Asks for the password of an existing backup. Null after backing out.
Future<String?> askPassword(BuildContext context) =>
    showVSheet<String>(context, builder: (context) => const _PasswordSheet(creating: false));

class _PasswordSheet extends StatefulWidget {
  const _PasswordSheet({required this.creating, this.title});

  final bool creating;
  final String? title;

  @override
  State<_PasswordSheet> createState() => _PasswordSheetState();
}

class _PasswordSheetState extends State<_PasswordSheet> {
  final _password = TextEditingController();
  final _repeat = TextEditingController();
  bool _hidden = true;
  String? _error;
  String? _repeatError;

  @override
  void dispose() {
    _password.dispose();
    _repeat.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    final password = _password.text;
    if (!widget.creating) {
      if (password.isNotEmpty) Navigator.of(context).pop(password);
      return;
    }
    const shortest = SealedBackup.minPasswordLength;
    setState(() {
      _error = password.length < shortest ? l10n.passwordShort(shortest) : null;
      _repeatError = _error == null && password != _repeat.text ? l10n.passwordDiffers : null;
    });
    if (_error == null && _repeatError == null) Navigator.of(context).pop(password);
  }

  void _forget(String _) {
    if (_error != null || _repeatError != null) {
      setState(() => _error = _repeatError = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return VSheet(
      title: widget.title ?? (widget.creating ? l10n.dataBackupCreate : l10n.dataPasswordTitle),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          VButton(
            label: widget.creating ? l10n.dataBackupWithPassword : l10n.dataPasswordOpen,
            icon: VIcon.lock,
            expand: true,
            onTap: _submit,
          ),
          if (widget.creating) ...[
            const SizedBox(height: 8),
            VButton(
              label: l10n.dataBackupWithout,
              kind: ButtonKind.quiet,
              expand: true,
              onTap: () => Navigator.of(context).pop(''),
            ),
          ],
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VTextField(
            controller: _password,
            label: l10n.passwordField,
            error: _error,
            icon: VIcon.lock,
            autofocus: !widget.creating,
            obscured: _hidden,
            keyboardType: TextInputType.visiblePassword,
            textCapitalization: TextCapitalization.none,
            textInputAction: widget.creating ? TextInputAction.next : TextInputAction.done,
            onChanged: _forget,
            onSubmitted: widget.creating ? null : (_) => _submit(),
            suffix: IconOrb(
              icon: _hidden ? VIcon.eye : VIcon.eyeOff,
              label: _hidden ? l10n.passwordShow : l10n.passwordHide,
              quiet: true,
              onTap: () => setState(() => _hidden = !_hidden),
            ),
          ),
          if (widget.creating) ...[
            const SizedBox(height: 14),
            VTextField(
              controller: _repeat,
              label: l10n.passwordRepeat,
              error: _repeatError,
              icon: VIcon.lock,
              obscured: _hidden,
              keyboardType: TextInputType.visiblePassword,
              textCapitalization: TextCapitalization.none,
              textInputAction: TextInputAction.done,
              onChanged: _forget,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            Text(l10n.dataBackupPasswordNote, style: context.text.caption),
            const SizedBox(height: 8),
            Text(l10n.dataBackupPlain, style: context.text.captionFaint),
          ],
        ],
      ),
    );
  }
}
