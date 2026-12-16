import 'package:flutter/foundation.dart';
import 'package:widgetbook/widgetbook.dart';

/// Viewports for the Widgetbook Viewport addon.
///
/// Only sizes: the product runs on mobile and on web, so the desktop entries
/// are browser viewports, not native desktop platforms.
const List<ViewportData> piguiViewports = [
  ViewportData(
    name: 'Mobile 390 x 844',
    width: 390,
    height: 844,
    pixelRatio: 3,
    platform: TargetPlatform.iOS,
  ),
  ViewportData(
    name: 'Mobile small 360 x 640',
    width: 360,
    height: 640,
    pixelRatio: 2.75,
    platform: TargetPlatform.android,
  ),
  ViewportData(
    name: 'Web 1440 x 900',
    width: 1440,
    height: 900,
    pixelRatio: 1,
    platform: TargetPlatform.android,
  ),
  ViewportData(
    name: 'Web 1024 x 768',
    width: 1024,
    height: 768,
    pixelRatio: 1,
    platform: TargetPlatform.android,
  ),
];
