import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/brands.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_theme.dart';

void main() {
  group('brand themes', () {
    test('every brand has a unique id', () {
      final ids = piguiBrands.map((b) => b.id).toSet();
      expect(ids.length, piguiBrands.length);
    });

    for (final brand in piguiBrands) {
      test('${brand.displayName} builds a theme with its brand', () {
        final theme = buildPiguiTheme(brand);
        final extension = theme.extension<PiguiTheme>();

        expect(extension, isNotNull);
        expect(extension!.brand.id, brand.id);
        expect(theme.colorScheme.primary, brand.colors.action);
        expect(theme.scaffoldBackgroundColor, brand.colors.canvas);
      });

      test('${brand.displayName} keeps the 48 dp touch minimum', () {
        expect(brand.controlHeight, greaterThanOrEqualTo(48));
      });
    }

    test('Rewards uses the entry-flow action color and Poppins', () {
      final theme = buildPiguiTheme(rewardsBrand);
      expect(rewardsBrand.colors.action, const Color(0xFFED6A1A));
      expect(rewardsBrand.fontFamily, 'packages/pigui_apps_widgetbook/Poppins');
      expect(
        theme.extension<PiguiTheme>()!.typography.body.fontFamily,
        'packages/pigui_apps_widgetbook/Poppins',
      );
    });
  });
}
