import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// A link inside the legal text, for example "Privacy policy".
@immutable
class PiguiLegalLink {
  const PiguiLegalLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;
}

/// Legal row shown under the fields: a sentence with the documents as links
/// and, optionally, a checkbox to accept them.
///
/// The row is optional. An app that does not need it simply does not place it
/// on the screen. With [onAcceptedChanged] the checkbox appears; without it the
/// row is text with links only (for example, a notice on login).
///
/// Based on the terms row of Pigui Rewards' registration step two: a 22 pt
/// checkbox, gray-blue text and orange links.
class PiguiLegalConsent extends StatefulWidget {
  const PiguiLegalConsent({
    super.key,
    required this.links,
    this.prefix = 'I agree to the ',
    this.joiner = ', ',
    this.lastJoiner = ' and ',
    this.suffix = '.',
    this.accepted = false,
    this.onAcceptedChanged,
    this.checkboxLabel = 'I accept the terms and conditions',
    this.errorText,
    this.enabled = true,
  });

  /// Documents to link, in the order they read in the sentence.
  final List<PiguiLegalLink> links;

  /// Text before the first link.
  final String prefix;

  /// Between links, except the last pair.
  final String joiner;

  /// Between the last two links.
  final String lastJoiner;

  /// After the last link.
  final String suffix;

  /// Checkbox value. Only used when [onAcceptedChanged] is set.
  final bool accepted;

  /// Called when the checkbox changes. Null hides the checkbox.
  final ValueChanged<bool>? onAcceptedChanged;

  /// Read to screen readers for the checkbox.
  final String checkboxLabel;

  /// Shown under the row, for example when the user has not accepted yet.
  final String? errorText;

  final bool enabled;

  @override
  State<PiguiLegalConsent> createState() => _PiguiLegalConsentState();
}

class _PiguiLegalConsentState extends State<PiguiLegalConsent> {
  late List<TapGestureRecognizer> _recognizers = _createRecognizers();

  List<TapGestureRecognizer> _createRecognizers() => [
    for (var i = 0; i < widget.links.length; i++)
      // Reads the link at tap time, so a new callback is used without
      // rebuilding the recognizer.
      TapGestureRecognizer()..onTap = () => widget.links[i].onTap(),
  ];

  @override
  void didUpdateWidget(PiguiLegalConsent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.links.length != widget.links.length) {
      _disposeRecognizers();
      _recognizers = _createRecognizers();
    }
  }

  void _disposeRecognizers() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
  }

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  List<InlineSpan> _sentence(PiguiTheme theme) {
    final linkStyle = theme.typography.caption.copyWith(
      color: theme.colors.link,
      fontWeight: FontWeight.w500,
    );
    final spans = <InlineSpan>[TextSpan(text: widget.prefix)];
    for (var i = 0; i < widget.links.length; i++) {
      if (i > 0) {
        final isLast = i == widget.links.length - 1;
        spans.add(TextSpan(text: isLast ? widget.lastJoiner : widget.joiner));
      }
      spans.add(
        TextSpan(
          text: widget.links[i].label,
          style: linkStyle,
          recognizer: _recognizers[i],
        ),
      );
    }
    spans.add(TextSpan(text: widget.suffix));
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final hasError = widget.errorText != null;
    final hasCheckbox = widget.onAcceptedChanged != null;

    final sentence = Text.rich(
      TextSpan(
        style: theme.typography.caption.copyWith(
          color: colors.secondaryText,
          height: 1.6,
        ),
        children: _sentence(theme),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (hasCheckbox) ...[
              Semantics(
                checked: widget.accepted,
                label: widget.checkboxLabel,
                child: SizedBox.square(
                  dimension: 48,
                  child: Checkbox(
                    value: widget.accepted,
                    onChanged: widget.enabled
                        ? (value) => widget.onAcceptedChanged!(value ?? false)
                        : null,
                    activeColor: colors.action,
                    checkColor: Colors.white,
                    isError: hasError,
                    side: WidgetStateBorderSide.resolveWith(
                      (states) => states.contains(WidgetState.selected)
                          ? BorderSide.none
                          : BorderSide(
                              color: hasError
                                  ? colors.errorText
                                  : const Color(0xFFB9C3D1),
                              width: 1.5,
                            ),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(theme.metrics.scale(5)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(child: sentence),
          ],
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, size: 16, color: colors.errorText),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(widget.errorText!, style: theme.typography.error),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
