import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Footer row of an entry screen: a Back button beside the primary button.
///
/// When [onBack] is null the primary button takes the full width and the Back
/// button is not shown.
class PiguiAuthActions extends StatelessWidget {
  const PiguiAuthActions({
    super.key,
    required this.primary,
    this.onBack,
    this.backLabel = 'Back',
  });

  final Widget primary;
  final VoidCallback? onBack;
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    if (onBack == null) return primary;
    return Row(
      children: [
        _BackButton(onPressed: onBack!, label: backLabel),
        SizedBox(width: PiguiTheme.of(context).metrics.scale(12)),
        Expanded(child: primary),
      ],
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onPressed, required this.label});

  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final radius = BorderRadius.circular(theme.fieldRadius);

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: theme.metrics.scale(88),
          minHeight: theme.controlHeight,
        ),
        child: Material(
          color: colors.background,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: colors.border),
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: radius,
            highlightColor: colors.action.withValues(alpha: 0.16),
            splashColor: colors.action.withValues(alpha: 0.07),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: theme.metrics.scale(10)),
              child: SizedBox(
                height: theme.controlHeight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.arrow_back_rounded,
                      size: theme.metrics.scale(16),
                      color: colors.secondaryText,
                    ),
                    SizedBox(width: theme.metrics.scale(6)),
                    Text(
                      label,
                      style: theme.typography.caption.copyWith(
                        fontWeight: FontWeight.w500,
                        color: colors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
