import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Text link in the brand link color.
class PiguiTextLink extends StatelessWidget {
  const PiguiTextLink({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: const Size(0, 40),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        foregroundColor: theme.colors.link,
        overlayColor: theme.colors.link,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
      ),
      child: Text(label, style: theme.typography.link),
    );
  }
}

/// A muted question followed by a link, for example "New to Pigui? Create an
/// account".
class PiguiAuthAlternate extends StatelessWidget {
  const PiguiAuthAlternate({
    super.key,
    required this.question,
    required this.action,
    required this.onPressed,
  });

  final String question;
  final String action;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          question,
          style: theme.typography.caption.copyWith(
            color: theme.colors.mutedText,
          ),
        ),
        PiguiTextLink(label: action, onPressed: onPressed),
      ],
    );
  }
}
