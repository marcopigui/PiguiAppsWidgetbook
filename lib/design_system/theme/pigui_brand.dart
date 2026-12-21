import 'package:flutter/material.dart';

/// Color values one product uses.
///
/// Components never hold these values: they read them from `PiguiTheme`.
@immutable
class PiguiColors {
  const PiguiColors({
    required this.action,
    required this.actionPressed,
    required this.ink,
    required this.label,
    required this.secondaryText,
    required this.mutedText,
    required this.hintText,
    required this.link,
    required this.border,
    required this.error,
    required this.errorText,
    required this.valid,
    required this.background,
    required this.canvas,
    required this.disabledSurface,
    required this.track,
    required this.softBorder,
    required this.icon,
    required this.disabled,
    required this.success,
    required this.successSurface,
    required this.warning,
    required this.warningSurface,
    required this.caution,
    required this.selectedSurface,
    required this.selectedBorder,
  });

  /// Primary action fill and focus color.
  final Color action;
  final Color actionPressed;

  /// Titles and typed text.
  final Color ink;

  /// Field label and secondary button text.
  final Color label;
  final Color secondaryText;

  /// Subtitles and helper text.
  final Color mutedText;
  final Color hintText;
  final Color link;

  /// Resting border of fields and secondary buttons.
  final Color border;

  final Color error;
  final Color errorText;
  final Color valid;

  /// Field and card surface.
  final Color background;

  /// Scaffold background.
  final Color canvas;

  /// Fill of a disabled field.
  final Color disabledSurface;

  /// Light fill behind icons and the "Allow" status.
  final Color track;

  /// Soft border of list rows.
  final Color softBorder;

  /// Icons drawn on [track].
  final Color icon;

  /// Icon of an unavailable item.
  final Color disabled;

  /// Granted status text and icon.
  final Color success;
  final Color successSurface;

  /// Denied status text and surface.
  final Color warning;
  final Color warningSurface;

  /// Medium password strength.
  final Color caution;

  /// Selected choice card.
  final Color selectedSurface;
  final Color selectedBorder;
}

/// One product's identity: colors plus the shape values that differ between
/// products. Each product has exactly one of these in `lib/brands/`.
@immutable
class PiguiBrand {
  const PiguiBrand({
    required this.id,
    required this.displayName,
    required this.accent,
    required this.logoColor,
    required this.splashLabel,
    required this.wordmarkColor,
    required this.colors,
    this.fontFamily = 'packages/pigui_apps_widgetbook/Poppins',
    this.buttonRadius = 14,
    this.fieldRadius = 12,
    this.controlHeight = 48,
  });

  /// Stable identifier, used for lookups and tests.
  final String id;

  /// Name shown in Widgetbook.
  final String displayName;

  /// Main brand color (`#F05A28`, `#1C2B4C` or `#3FA7A8`). Shown as a swatch,
  /// not used as the action color.
  final Color accent;

  /// Color of the splash logo tile. The video's blue (Rewards mobile) or orange
  /// (Rewards web) background is remapped to this color; the white pig stays
  /// white.
  final Color logoColor;

  /// Text under the splash logo, for example "Rewards APP".
  final String splashLabel;

  /// Color of the product name under "pigui" in the side menu. Each product
  /// sets its own, usually its brand color.
  final Color wordmarkColor;

  final PiguiColors colors;
  final String fontFamily;
  final double buttonRadius;
  final double fieldRadius;

  /// Height of fields and buttons. Never below the 48 dp touch minimum.
  final double controlHeight;
}
