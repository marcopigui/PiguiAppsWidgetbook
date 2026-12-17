import 'package:flutter/material.dart';

import 'pigui_brand.dart';
import 'pigui_scaled_metrics.dart';
import 'pigui_typography.dart';

/// Smallest size a touch target may have (Rewards' `Touch.min`). Control
/// heights never go below it, whatever the density.
const double kPiguiTouchMin = 48;

/// Theme extension that carries the active brand into the widget tree.
///
/// Components read it with [PiguiTheme.of]. Nothing in the design system
/// imports a specific brand: the brand is passed in by the app or Widgetbook.
///
/// [PiguiTheme.of] returns the theme already resolved for the current view:
/// its [typography] and shape values are scaled by the device density, as in
/// Rewards. The extension stored in `ThemeData` is unscaled.
@immutable
class PiguiTheme extends ThemeExtension<PiguiTheme> {
  PiguiTheme({required this.brand, this.metrics = PiguiScaledMetrics.unscaled})
    : typography = PiguiTypography(
        colors: brand.colors,
        fontFamily: brand.fontFamily,
        metrics: metrics,
      );

  final PiguiBrand brand;

  /// Density factor used for [typography] and the shape getters below.
  final PiguiScaledMetrics metrics;

  final PiguiTypography typography;

  PiguiColors get colors => brand.colors;

  /// Radius of buttons, scaled as Rewards' `AuthTones.buttonRadius`.
  double get buttonRadius => metrics.scale(brand.buttonRadius);

  /// Radius of fields and boxes, scaled as Rewards' `AuthTones.fieldRadius`.
  double get fieldRadius => metrics.scale(brand.fieldRadius);

  /// Height of fields and buttons. Scaled, but never below the touch minimum,
  /// as Rewards' `AuthTones.controlHeight`.
  double get controlHeight => metrics
      .scale(brand.controlHeight)
      .clamp(kPiguiTouchMin, double.infinity)
      .toDouble();

  /// Returns this theme resolved for the current view's density.
  static PiguiTheme of(BuildContext context) {
    final base = Theme.of(context).extension<PiguiTheme>();
    assert(
      base != null,
      'No PiguiTheme found. Build the ThemeData with buildPiguiTheme().',
    );
    return PiguiTheme(
      brand: base!.brand,
      metrics: PiguiScaledMetrics.of(context),
    );
  }

  @override
  PiguiTheme copyWith({PiguiBrand? brand}) =>
      PiguiTheme(brand: brand ?? this.brand, metrics: metrics);

  @override
  PiguiTheme lerp(ThemeExtension<PiguiTheme>? other, double t) {
    if (other is! PiguiTheme) return this;
    return t < 0.5 ? this : other;
  }
}

/// Builds the Material theme for one brand.
///
/// Material widgets (text selection, progress indicators) pick up the brand's
/// action color and font. Components read [PiguiTheme] directly.
ThemeData buildPiguiTheme(PiguiBrand brand) {
  final colors = brand.colors;
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colors.action,
      primary: colors.action,
      surface: colors.background,
      error: colors.error,
    ),
    scaffoldBackgroundColor: colors.canvas,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(fontFamily: brand.fontFamily),
    primaryTextTheme: base.primaryTextTheme.apply(fontFamily: brand.fontFamily),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.action),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colors.action,
      selectionHandleColor: colors.action,
      selectionColor: colors.action.withValues(alpha: 0.2),
    ),
    extensions: [PiguiTheme(brand: brand)],
  );
}
