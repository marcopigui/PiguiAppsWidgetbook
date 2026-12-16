import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/components/pigui_button.dart';

import 'helpers.dart';

void main() {
  testWidgets('shows its label and calls onPressed when tapped', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiButton(label: 'Continue', onPressed: () => taps++),
      ),
    );

    expect(find.text('Continue'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    expect(taps, 1);
  });

  testWidgets('does not call onPressed when disabled', (tester) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        const PiguiButton(label: 'Continue', onPressed: null),
      ),
    );

    await tester.tap(find.text('Continue'));
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('shows a spinner instead of the label while loading', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiButton(label: 'Save', onPressed: () {}, loading: true),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Save'), findsNothing);
  });

  testWidgets('renders every variant without errors', (tester) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        Column(
          children: [
            for (final kind in PiguiButtonKind.values)
              PiguiButton(label: kind.name, kind: kind, onPressed: () {}),
          ],
        ),
      ),
    );

    for (final kind in PiguiButtonKind.values) {
      expect(find.text(kind.name), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });
}
