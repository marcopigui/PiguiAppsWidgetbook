import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Density compensation of Pigui Rewards (`lib/utils/scaled_metrics.dart`).
///
/// Rewards divides every design value by how far the device density is from a
/// reference density of 2.6, so a phone with a high density does not draw
/// everything larger than the design. This class ports that formula exactly,
/// including its platform split:
///
/// - Web: factor 1.0. The browser density depends on the monitor and zoom.
/// - Android: `scale(v) = v / factor`.
/// - iOS: `scale(v) = v / sqrt(factor)`, a softer adjustment for dimensions.
/// - Fonts: `scaledFontSize(s) = s / min(factor, 1.4)`, on every platform.
///
/// The system text scale is NOT applied here. Flutter applies `TextScaler` on
/// top of the font sizes this class returns, so accessibility scaling is
/// applied once.
///
/// Consumers never create this object: [PiguiTheme.of] resolves it from the
/// current `MediaQuery`.
@immutable
class PiguiScaledMetrics {
  const PiguiScaledMetrics._({required this.factor, required this.isIOS});

  /// Reference density of the design (Rewards' `_basePixelRatio`).
  static const double referencePixelRatio = 2.6;

  /// Upper bound of the divisor used for font sizes (Rewards' `scaledFontSize`).
  static const double maxFontFactor = 1.4;

  /// Factor 1.0: values are logical pixels as Rewards draws them on web.
  static const PiguiScaledMetrics unscaled = PiguiScaledMetrics._(
    factor: 1.0,
    isIOS: false,
  );

  /// Resolves the metrics of the current view.
  factory PiguiScaledMetrics.of(BuildContext context) {
    return PiguiScaledMetrics.resolve(
      pixelRatio: MediaQuery.devicePixelRatioOf(context),
      platform: defaultTargetPlatform,
      isWeb: kIsWeb,
    );
  }

  /// Pure resolution, so the formula can be tested for every platform.
  @visibleForTesting
  factory PiguiScaledMetrics.resolve({
    required double pixelRatio,
    required TargetPlatform platform,
    required bool isWeb,
  }) {
    final factor = isWeb ? 1.0 : pixelRatio / referencePixelRatio;
    return PiguiScaledMetrics._(
      factor: factor,
      isIOS: platform == TargetPlatform.iOS,
    );
  }

  /// Density factor: 1.0 on web and at the reference density.
  final double factor;

  final bool isIOS;

  /// Scales a dimension (padding, gaps, radii, icon sizes, control heights).
  double scale(double value) {
    if (isIOS) return value / math.sqrt(factor);
    return value / factor;
  }

  /// Scales a font size. Use it for every text style, never for dimensions.
  double scaledFontSize(double size) {
    return size / math.min(factor, maxFontFactor);
  }
}
