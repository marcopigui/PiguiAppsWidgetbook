import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_scaled_metrics.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_theme.dart';

PiguiScaledMetrics _android(double dpr) => PiguiScaledMetrics.resolve(
  pixelRatio: dpr,
  platform: TargetPlatform.android,
  isWeb: false,
);

PiguiScaledMetrics _ios(double dpr) => PiguiScaledMetrics.resolve(
  pixelRatio: dpr,
  platform: TargetPlatform.iOS,
  isWeb: false,
);

PiguiScaledMetrics _web(double dpr) => PiguiScaledMetrics.resolve(
  pixelRatio: dpr,
  platform: TargetPlatform.android,
  isWeb: true,
);

void main() {
  group('factor', () {
    test('is dpr / 2.6 on Android', () {
      expect(_android(3.5).factor, closeTo(3.5 / 2.6, 1e-9));
    });

    test('is 1.0 at the reference density', () {
      expect(_android(2.6).factor, closeTo(1.0, 1e-9));
    });

    test('is 1.0 on web whatever the pixel ratio', () {
      expect(_web(1.0).factor, 1.0);
      expect(_web(3.5).factor, 1.0);
      expect(_web(2.0).scale(16), 16);
      expect(_web(1.0).scaledFontSize(26), 26);
    });
  });

  group('scale (dimensions)', () {
    test('divides by the factor on Android', () {
      expect(_android(3.5).scale(16), closeTo(16 / (3.5 / 2.6), 1e-9));
    });

    test('divides by sqrt(factor) on iOS', () {
      final factor = 2.0 / 2.6;
      expect(_ios(2.0).scale(14), closeTo(14 / math.sqrt(factor), 1e-9));
    });

    test('matches Rewards on a 3.0 Android (card radius 14 -> ~12.2)', () {
      expect(_android(3.0).scale(14), closeTo(14 / (3.0 / 2.6), 1e-9));
    });
  });

  group('scaledFontSize (fonts)', () {
    test('divides by the factor on Android, without the iOS square root', () {
      expect(_android(3.0).scaledFontSize(26), closeTo(26 / (3.0 / 2.6), 1e-9));
      expect(_ios(2.0).scaledFontSize(26), closeTo(26 / (2.0 / 2.6), 1e-9));
    });

    test('caps the divisor at 1.4 for very dense screens', () {
      // Factor 1.5 (dpr 3.9) would divide by 1.5; Rewards caps it at 1.4.
      expect(_android(3.9).scaledFontSize(26), closeTo(26 / 1.4, 1e-9));
    });

    test('does not cap the enlargement on low-density iPhones', () {
      expect(_ios(2.0).scaledFontSize(26), closeTo(26 / (2.0 / 2.6), 1e-9));
    });
  });

  group('unscaled', () {
    test('keeps values as they are', () {
      expect(PiguiScaledMetrics.unscaled.scale(48), 48);
      expect(PiguiScaledMetrics.unscaled.scaledFontSize(15), 15);
    });
  });

  group('theme shape values', () {
    test('control height never goes below the 48 touch minimum', () {
      final dense = PiguiTheme(
        brand: rewardsBrand,
        metrics: _android(3.9),
      );
      expect(dense.controlHeight, kPiguiTouchMin);
    });

    test('control height grows on iOS 2x, as Rewards does', () {
      final low = PiguiTheme(brand: rewardsBrand, metrics: _ios(2.0));
      expect(low.controlHeight, closeTo(48 / math.sqrt(2.0 / 2.6), 1e-9));
    });

    test('radii follow the density', () {
      final dense = PiguiTheme(brand: rewardsBrand, metrics: _android(3.0));
      expect(dense.buttonRadius, closeTo(14 / (3.0 / 2.6), 1e-9));
      expect(dense.fieldRadius, closeTo(12 / (3.0 / 2.6), 1e-9));
    });
  });

  group('PiguiTheme.of', () {
    testWidgets('resolves density from MediaQuery and ignores TextScaler', (
      tester,
    ) async {
      late double fontSize;
      late double scalerAfter;
      late double controlHeight;

      await tester.pumpWidget(
        MaterialApp(
          theme: buildPiguiTheme(rewardsBrand),
          home: MediaQuery(
            data: const MediaQueryData(
              devicePixelRatio: 3.5,
              textScaler: TextScaler.linear(2.0),
            ),
            child: Builder(
              builder: (context) {
                final theme = PiguiTheme.of(context);
                fontSize = theme.typography.title.fontSize!;
                controlHeight = theme.controlHeight;
                scalerAfter = MediaQuery.textScalerOf(context).scale(1);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      // Density is applied once, here. Flutter applies the 2.0 text scale on
      // top when it paints the text; it is not multiplied in this value.
      expect(fontSize, closeTo(26 / (3.5 / 2.6), 1e-9));
      expect(scalerAfter, 2.0);
      // 48 / 1.35 is below the touch minimum, so Rewards keeps 48.
      expect(controlHeight, kPiguiTouchMin);
    });
  });
}
