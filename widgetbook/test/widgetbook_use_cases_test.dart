import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';
import 'package:pigui_widgetbook/use_cases/auth_use_cases.dart';
import 'package:pigui_widgetbook/use_cases/permission_use_cases.dart';
import 'package:pigui_widgetbook/use_cases/registration_use_cases.dart';

/// Renders every screen use case in a mobile viewport, under every brand, so a
/// layout error shows up in tests and not only in the browser.
void main() {
  final screens = [
    ...loginUseCases(),
    ...permissionUseCases(),
    ...registrationUseCases(),
  ];

  for (final brand in piguiBrands) {
    for (final useCase in screens) {
      testWidgets('${useCase.name} renders under ${brand.displayName}', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            theme: buildPiguiTheme(brand),
            home: Builder(builder: (context) => useCase.builder(context)),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull);
      });
    }
  }
}
