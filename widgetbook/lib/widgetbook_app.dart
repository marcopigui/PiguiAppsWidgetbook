import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

import 'use_cases/auth_use_cases.dart';
import 'use_cases/component_use_cases.dart';
import 'use_cases/foundation_use_cases.dart';
import 'use_cases/navigation_use_cases.dart';
import 'use_cases/permission_use_cases.dart';
import 'use_cases/registration_use_cases.dart';
import 'use_cases/splash_use_cases.dart';
import 'viewports.dart';

/// Widgetbook catalogue for the Pigui design system.
///
/// - Theme addon: one entry per brand, built with [buildPiguiTheme].
/// - Viewport addon: mobile and web sizes from [piguiViewports].
class PiguiWidgetbookApp extends StatelessWidget {
  const PiguiWidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: _directories,
      addons: [
        MaterialThemeAddon(
          themes: [
            for (final brand in piguiBrands)
              WidgetbookTheme<ThemeData>(
                name: brand.displayName,
                data: buildPiguiTheme(brand),
              ),
          ],
        ),
        ViewportAddon(piguiViewports),
      ],
    );
  }
}

final List<WidgetbookNode> _directories = [
  WidgetbookFolder(
    name: 'Foundations',
    children: [
      WidgetbookComponent(name: 'Colors', useCases: colorUseCases()),
      WidgetbookComponent(name: 'Typography', useCases: typographyUseCases()),
    ],
  ),
  WidgetbookFolder(
    name: 'Components',
    children: [
      WidgetbookComponent(name: 'Button', useCases: buttonUseCases()),
      WidgetbookComponent(
        name: 'Labeled text field',
        useCases: textFieldUseCases(),
      ),
    ],
  ),
  WidgetbookFolder(
    name: 'Navigation',
    children: [
      WidgetbookComponent(
        name: 'Main navigation',
        useCases: navigationUseCases(),
      ),
    ],
  ),
  WidgetbookFolder(
    name: 'Screens',
    children: [
      WidgetbookComponent(name: 'Permissions', useCases: permissionUseCases()),
      WidgetbookComponent(name: 'Login', useCases: loginUseCases()),
      WidgetbookComponent(
        name: 'Registration',
        useCases: registrationUseCases(),
      ),
      WidgetbookComponent(name: 'Splash', useCases: splashUseCases()),
    ],
  ),
  WidgetbookFolder(
    name: 'Brands',
    children: [
      WidgetbookComponent(name: 'Compare', useCases: brandComparisonUseCases()),
    ],
  ),
];
