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
        const SizedBox(width: 12),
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
    final brand = theme.brand;
    final radius = BorderRadius.circular(brand.fieldRadius);

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: 88,
          minHeight: brand.controlHeight,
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
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: SizedBox(
                height: brand.controlHeight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.arrow_back_rounded,
                      size: 16,
                      color: colors.secondaryText,
                    ),
                    const SizedBox(width: 6),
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
