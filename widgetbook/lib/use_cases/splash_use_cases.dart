import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';
import 'package:pigui_widgetbook/splash_preview_assets.dart';

/// Splash use cases: the default brand, and the three brands side by side.
/// The intro slot and reduced motion are not shown here, as approved.
List<WidgetbookUseCase> splashUseCases() => [
  WidgetbookUseCase(
    name: 'Default',
    builder: (context) =>
        PiguiSplashScreen(assets: rewardsSplashPreview, onFinished: () {}),
  ),
  WidgetbookUseCase(
    name: 'Brand comparison',
    builder: (context) => SingleChildScrollView(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 16,
        children: [
          for (final brand in piguiBrands)
            SizedBox(
              width: 360,
              height: 480,
              child: Theme(
                data: buildPiguiTheme(brand),
                child: Builder(
                  builder: (context) => PiguiSplashScreen(
                    assets: rewardsSplashPreview,
                    onFinished: () {},
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  ),
];
