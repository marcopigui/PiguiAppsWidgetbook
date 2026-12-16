import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/auth/pigui_legal_consent.dart';

import '../helpers.dart';

TapGestureRecognizer? _linkRecognizer(WidgetTester tester, String label) {
  TapGestureRecognizer? found;
  for (final rich in tester.widgetList<RichText>(find.byType(RichText))) {
    rich.text.visitChildren((span) {
      if (span is TextSpan &&
          span.text == label &&
          span.recognizer is TapGestureRecognizer) {
        found = span.recognizer as TapGestureRecognizer;
      }
      return found == null;
    });
  }
  return found;
}

void main() {
  testWidgets('without a callback there is no checkbox, only the sentence', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLegalConsent(
          links: [PiguiLegalLink(label: 'Privacy & policy', onTap: () {})],
        ),
      ),
    );

    expect(find.byType(Checkbox), findsNothing);
    expect(find.textContaining('Privacy & policy'), findsOneWidget);
  });

  testWidgets('the checkbox reports the new value', (tester) async {
    bool? reported;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLegalConsent(
          links: [PiguiLegalLink(label: 'Privacy & policy', onTap: () {})],
          onAcceptedChanged: (value) => reported = value,
        ),
      ),
    );

    await tester.tap(find.byType(Checkbox));
    expect(reported, isTrue);
  });

  testWidgets('each link calls its own callback', (tester) async {
    var terms = 0;
    var privacy = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLegalConsent(
          links: [
            PiguiLegalLink(label: 'General terms', onTap: () => terms++),
            PiguiLegalLink(label: 'Privacy & policy', onTap: () => privacy++),
          ],
        ),
      ),
    );

    _linkRecognizer(tester, 'General terms')!.onTap!();
    _linkRecognizer(tester, 'Privacy & policy')!.onTap!();
    expect(terms, 1);
    expect(privacy, 1);
  });

  testWidgets('shows the error under the row', (tester) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLegalConsent(
          links: [PiguiLegalLink(label: 'Privacy & policy', onTap: () {})],
          onAcceptedChanged: (_) {},
          errorText: 'Accept the terms to continue.',
        ),
      ),
    );

    expect(find.text('Accept the terms to continue.'), findsOneWidget);
  });
}
