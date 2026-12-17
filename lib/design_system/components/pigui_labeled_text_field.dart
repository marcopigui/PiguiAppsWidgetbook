import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Text field with its label above the box. Used by login and registration.
///
/// - Resting: thin gray border.
/// - Focused: action-colored border with a soft halo.
/// - Error: red border and halo, with the message below the field.
/// - [valid]: green border and ring, for example a password confirmation that
///   matches. The error wins over [valid].
///
/// [labelTrailing] sits on the same line as the label, to the right. The
/// design system only provides the slot; each app decides what goes there.
class PiguiLabeledTextField extends StatefulWidget {
  const PiguiLabeledTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.errorText,
    this.helperText,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
    this.onChanged,
    this.leading,
    this.trailing,
    this.labelTrailing,
    this.enabled = true,
    this.focusNode,
    this.valid = false,
    this.accent,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;

  /// Widget at the start of the input, for example a country code button.
  final Widget? leading;

  /// Widget at the end of the input, for example a password visibility toggle.
  final Widget? trailing;

  /// Widget on the label line, to the right of the label.
  final Widget? labelTrailing;
  final bool enabled;

  /// Lets the parent move focus, for example from password to confirmation.
  final FocusNode? focusNode;

  final bool valid;

  /// Border color used when there is no error and the field is not [valid],
  /// for example the strength color of a new password. Null keeps the focus
  /// and rest colors.
  final Color? accent;

  @override
  State<PiguiLabeledTextField> createState() => _PiguiLabeledTextFieldState();
}

class _PiguiLabeledTextFieldState extends State<PiguiLabeledTextField> {
  FocusNode? _ownFocusNode;
  bool _focused = false;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(PiguiLabeledTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _ownFocusNode)?.removeListener(_onFocusChange);
      _focusNode.addListener(_onFocusChange);
      _focused = _focusNode.hasFocus;
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _ownFocusNode?.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (_focusNode.hasFocus != _focused) {
      setState(() => _focused = _focusNode.hasFocus);
    }
  }

  bool get _hasError => widget.errorText != null;
  bool get _isValid => widget.valid && !_hasError;

  Color _borderColor(PiguiTheme theme) {
    if (_hasError) return theme.colors.error;
    if (_isValid) return theme.colors.valid;
    if (widget.accent != null) return widget.accent!;
    if (_focused) return theme.colors.action;
    return theme.colors.border;
  }

  /// The ring sits outside the border, like a box-shadow without blur.
  List<BoxShadow>? _ring(PiguiTheme theme) {
    if (_hasError) {
      return [
        BoxShadow(
          color: theme.colors.error.withValues(alpha: 0.09),
          spreadRadius: _focused ? 3 : 2,
        ),
      ];
    }
    if (_isValid) {
      return [
        BoxShadow(color: theme.colors.valid, spreadRadius: 1),
        if (_focused)
          BoxShadow(
            color: theme.colors.valid.withValues(alpha: 0.09),
            spreadRadius: 4,
          ),
      ];
    }
    final accent = widget.accent;
    if (accent != null) {
      return [
        BoxShadow(color: accent, spreadRadius: 1),
        if (_focused)
          BoxShadow(color: accent.withValues(alpha: 0.1), spreadRadius: 4),
      ];
    }
    if (_focused) {
      return [
        BoxShadow(
          color: theme.colors.action.withValues(alpha: 0.07),
          spreadRadius: 3,
        ),
      ];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final typography = theme.typography;
    final colors = theme.colors;
    final radius = BorderRadius.circular(theme.fieldRadius);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.label,
                style: typography.label.copyWith(
                  color: _hasError ? colors.errorText : colors.label,
                ),
              ),
            ),
            if (widget.labelTrailing != null) widget.labelTrailing!,
          ],
        ),
        SizedBox(height: theme.metrics.scale(6)),
        AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          constraints: BoxConstraints(minHeight: theme.controlHeight),
          padding: EdgeInsets.only(
            left: widget.leading == null ? theme.metrics.scale(13) : theme.metrics.scale(4),
            right: widget.trailing == null ? theme.metrics.scale(13) : theme.metrics.scale(2),
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.enabled ? colors.background : colors.disabledSurface,
            borderRadius: radius,
            border: Border.all(color: _borderColor(theme)),
            boxShadow: _ring(theme),
          ),
          child: Row(
            children: [
              if (widget.leading != null) widget.leading!,
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  obscureText: widget.obscure,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  autofillHints: widget.autofillHints,
                  onSubmitted: widget.onSubmitted,
                  onChanged: widget.onChanged,
                  autocorrect: false,
                  cursorColor: colors.action,
                  style: typography.input,
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: theme.metrics.scale(12)),
                    hintText: widget.hint,
                    hintStyle: typography.hint,
                  ),
                ),
              ),
              if (widget.trailing != null) widget.trailing!,
            ],
          ),
        ),
        if (_hasError || widget.helperText != null)
          Padding(
            padding: EdgeInsets.only(top: theme.metrics.scale(6)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_hasError) ...[
                  Icon(Icons.error_outline, size: theme.metrics.scale(16), color: colors.errorText),
                  SizedBox(width: theme.metrics.scale(4)),
                ],
                Expanded(
                  child: Text(
                    widget.errorText ?? widget.helperText!,
                    style: _hasError ? typography.error : typography.caption,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
