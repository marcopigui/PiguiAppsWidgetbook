import 'package:flutter/material.dart';

import 'pigui_brand.dart';
import 'pigui_typography.dart';

/// Theme extension that carries the active brand into the widget tree.
///
/// Components read it with [PiguiTheme.of]. Nothing in the design system
/// imports a specific brand: the brand is passed in by the app or Widgetbook.
@immutable
class PiguiTheme extends ThemeExtension<PiguiTheme> {
  PiguiTheme({required this.brand})
    : typography = PiguiTypography(
        colors: brand.colors,
        fontFamily: brand.fontFamily,
      );

  final PiguiBrand brand;
  final PiguiTypography typography;

  PiguiColors get colors => brand.colors;

  static PiguiTheme of(BuildContext context) {
    final theme = Theme.of(context).extension<PiguiTheme>();
    assert(
      theme != null,
      'No PiguiTheme found. Build the ThemeData with buildPiguiTheme().',
    );
    return theme!;
  }

  @override
  PiguiTheme copyWith({PiguiBrand? brand}) =>
      PiguiTheme(brand: brand ?? this.brand);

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
