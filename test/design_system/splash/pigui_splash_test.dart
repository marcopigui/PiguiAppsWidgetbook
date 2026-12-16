import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/design_system/splash/pigui_splash_logo.dart';

/// Applies a 4x5 color matrix (as ColorFilter.matrix) to an RGB color in 0..1.
/// Offsets in the matrix are in 0..255, as in Flutter.
List<double> _apply(List<double> m, Color c) {
  double channel(int row) =>
      m[row * 5] * c.r +
      m[row * 5 + 1] * c.g +
      m[row * 5 + 2] * c.b +
      m[row * 5 + 4] / 255;

  return [channel(0), channel(1), channel(2)];
}

void main() {
  group('logo color matrix', () {
    const source = Color(0xFF4F65C9);

    test('the source background becomes the brand color', () {
      final m = splashLogoMatrix(
        source: source,
        target: const Color(0xFFED6A1A),
      );
      final result = _apply(m, source);
      expect(result[0], closeTo(0xED / 255, 0.01));
      expect(result[1], closeTo(0x6A / 255, 0.01));
      expect(result[2], closeTo(0x1A / 255, 0.01));
    });

    test('white stays white', () {
      final m = splashLogoMatrix(
        source: source,
        target: const Color(0xFF1C2B4C),
      );
      final result = _apply(m, Colors.white);
      for (final channel in result) {
        expect(channel, closeTo(1, 0.01));
      }
    });
  });
}
