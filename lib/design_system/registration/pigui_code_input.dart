import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/pigui_theme.dart';

/// Row of boxes for a one-time code.
///
/// The real text field sits over the boxes, with its text and cursor hidden, so
/// the keyboard, paste and autofill work as in a normal field. The next empty
/// box is the active one. Boxes animate their border over 140 ms, as in Rewards.
class PiguiCodeInput extends StatelessWidget {
  const PiguiCodeInput({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.length,
    required this.semanticsLabel,
    this.hasError = false,
    this.enabled = true,
    this.autofocus = true,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int length;

  /// Read to screen readers for the field, for example "Verification code".
  final String semanticsLabel;

  final bool hasError;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final gap = theme.metrics.scale(12);
    final boxWidth = theme.metrics.scale(58);
    final maxWidth = length * boxWidth + (length - 1) * gap;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: AnimatedBuilder(
          animation: Listenable.merge([controller, focusNode]),
          builder: (context, _) {
            final digits = controller.text;
            return Stack(
              children: [
                ExcludeSemantics(
                  child: Row(
                    children: [
                      for (var index = 0; index < length; index++) ...[
                        if (index > 0) SizedBox(width: gap),
                        Expanded(
                          child: _CodeBox(
                            digit: index < digits.length ? digits[index] : null,
                            active:
                                focusNode.hasFocus &&
                                index == digits.length.clamp(0, length - 1),
                            hasError: hasError,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Positioned.fill(
                  child: MergeSemantics(
                    child: Semantics(
                      label: semanticsLabel,
                      child: TextField(
                        controller: controller,
                        focusNode: focusNode,
                        enabled: enabled,
                        autofocus: autofocus,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.oneTimeCode],
                        enableSuggestions: false,
                        autocorrect: false,
                        showCursor: false,
                        style: const TextStyle(color: Colors.transparent),
                        cursorColor: Colors.transparent,
                        decoration: const InputDecoration.collapsed(
                          hintText: '',
                          border: InputBorder.none,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(length),
                        ],
                        onChanged: onChanged,
                        onSubmitted: onSubmitted,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CodeBox extends StatelessWidget {
  const _CodeBox({
    required this.digit,
    required this.active,
    required this.hasError,
  });

  final String? digit;
  final bool active;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;

    final Color borderColor;
    if (hasError) {
      borderColor = colors.error;
    } else if (active) {
      borderColor = colors.action;
    } else {
      borderColor = colors.border;
    }

    final List<BoxShadow>? ring;
    if (hasError) {
      ring = [
        BoxShadow(color: colors.error.withValues(alpha: 0.09), spreadRadius: 2),
      ];
    } else if (active) {
      ring = [
        BoxShadow(
          color: colors.action.withValues(alpha: 0.07),
          spreadRadius: 3,
        ),
      ];
    } else {
      ring = null;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      height: theme.metrics.scale(62),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(theme.fieldRadius),
        border: Border.all(color: borderColor),
        boxShadow: ring,
      ),
      child: digit != null
          ? Text(
              digit!,
              style: TextStyle(
                fontSize: theme.metrics.scaledFontSize(24),
                fontWeight: FontWeight.w500,
                color: hasError ? colors.errorText : colors.ink,
              ),
            )
          // A bar instead of a blinking cursor: the real field is hidden, so
          // the active box marks itself.
          : active
          ? Container(
            width: theme.metrics.scale(2),
            height: theme.metrics.scale(24),
            color: colors.action,
          )
          : const SizedBox.shrink(),
    );
  }
}
