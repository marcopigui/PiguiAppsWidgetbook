import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Button variants. Same set as Rewards `PiguiButton`.
enum PiguiButtonKind {
  /// Main action of the screen. Use only one per screen.
  primary,

  /// Secondary action: white with a border.
  secondary,

  /// Tertiary action: text only.
  ghost,

  /// Destructive action.
  danger,

  /// Low-emphasis destructive action: red text, no fill.
  dangerGhost,
}

/// The button of the design system.
///
/// Colors, radius and height come from the active brand. When [loading] is
/// true the button keeps its size and shows a spinner. When disabled it
/// fades instead of changing color, and [disabledReason] is announced to
/// screen readers.
class PiguiButton extends StatelessWidget {
  const PiguiButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = PiguiButtonKind.primary,
    this.loading = false,
    this.icon,
    this.expand = true,
    this.disabledReason,
  });

  final String label;
  final VoidCallback? onPressed;
  final PiguiButtonKind kind;
  final bool loading;
  final IconData? icon;

  /// Takes the full width of the parent when true.
  final bool expand;

  /// Read to screen readers when the button is disabled.
  final String? disabledReason;

  bool get _enabled => onPressed != null && !loading;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final brand = theme.brand;
    final corners = BorderRadius.circular(brand.buttonRadius);

    final fill = switch (kind) {
      PiguiButtonKind.primary => colors.action,
      PiguiButtonKind.danger => colors.error,
      PiguiButtonKind.secondary => colors.background,
      PiguiButtonKind.ghost => Colors.transparent,
      PiguiButtonKind.dangerGhost => Colors.transparent,
    };

    final ink = switch (kind) {
      PiguiButtonKind.primary => Colors.white,
      PiguiButtonKind.danger => Colors.white,
      PiguiButtonKind.secondary => colors.secondaryText,
      PiguiButtonKind.ghost => colors.secondaryText,
      PiguiButtonKind.dangerGhost => colors.error,
    };

    final border = kind == PiguiButtonKind.secondary
        ? BorderSide(color: colors.border)
        : BorderSide.none;

    final content = loading
        ? SizedBox.square(
            dimension: theme.metrics.scale(20),
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation(ink),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: theme.metrics.scale(18), color: ink),
                SizedBox(width: theme.metrics.scale(8)),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.typography.button.copyWith(color: ink),
                ),
              ),
            ],
          );

    final button = Opacity(
      opacity: _enabled ? 1 : 0.45,
      child: SizedBox(
        height: brand.controlHeight,
        child: Material(
          color: fill,
          borderRadius: corners,
          child: InkWell(
            onTap: _enabled ? onPressed : null,
            borderRadius: corners,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: corners,
                border: Border.fromBorderSide(border),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              alignment: Alignment.center,
              child: content,
            ),
          ),
        ),
      ),
    );

    return Semantics(
      button: true,
      enabled: _enabled,
      label: _enabled
          ? label
          : [label, if (disabledReason != null) disabledReason].join('. '),
      child: expand ? SizedBox(width: double.infinity, child: button) : button,
    );
  }
}
