import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/components/pigui_balanced_text.dart';
import 'package:pigui_apps_widgetbook/design_system/components/pigui_button.dart';
import 'package:pigui_apps_widgetbook/design_system/permissions/pigui_permission_item.dart';
import 'package:pigui_apps_widgetbook/design_system/permissions/pigui_permissions_screen.dart';

import 'helpers.dart';

PiguiPermissionItem _row(String name, PiguiPermissionState state) =>
    PiguiPermissionItem(
      icon: Icons.location_on_outlined,
      name: name,
      description: '$name description',
      allowHint: 'Allow $name',
      state: state,
    );

Widget _screen({
  required List<PiguiPermissionItem> items,
  ValueChanged<PiguiPermissionItem>? onRequest,
  VoidCallback? onContinue,
  bool busy = false,
  bool applying = false,
  bool checking = false,
  bool checkError = false,
  VoidCallback? onRetry,
  Widget? illustration,
}) {
  return PiguiPermissionsScreen(
    title: 'Good things are waiting for you.',
    items: items,
    onRequest: onRequest ?? (_) {},
    onContinue: onContinue ?? () {},
    busy: busy,
    applying: applying,
    checking: checking,
    checkError: checkError,
    onRetry: onRetry,
    illustration: illustration,
  );
}

void main() {
  testWidgets('shows the title, the rows and the illustration slot', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(
          items: [
            _row('Location', PiguiPermissionState.allow),
            _row('Microphone', PiguiPermissionState.granted),
          ],
          illustration: const SizedBox(key: Key('mascot')),
        ),
      ),
    );

    expect(find.text('Good things are waiting for you.'), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
    expect(find.text('Microphone'), findsOneWidget);
    expect(find.byKey(const Key('mascot')), findsOneWidget);
    expect(find.text('Allow'), findsOneWidget);
    expect(find.text('Allowed'), findsOneWidget);
  });

  testWidgets('tapping a requestable row reports that row', (tester) async {
    PiguiPermissionItem? requested;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(
          items: [_row('Location', PiguiPermissionState.allow)],
          onRequest: (item) => requested = item,
        ),
      ),
    );

    await tester.tap(find.text('Location'));
    expect(requested?.name, 'Location');
  });

  testWidgets('denied rows can be requested again', (tester) async {
    PiguiPermissionItem? requested;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(
          items: [_row('Location', PiguiPermissionState.denied)],
          onRequest: (item) => requested = item,
        ),
      ),
    );

    expect(find.text('Denied'), findsOneWidget);
    await tester.tap(find.text('Location'));
    expect(requested?.name, 'Location');
  });

  testWidgets('granted, blocked and unavailable rows are not tappable', (
    tester,
  ) async {
    var requests = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(
          items: [
            _row('Camera', PiguiPermissionState.granted),
            _row('Contacts', PiguiPermissionState.blocked),
            _row('Sensors', PiguiPermissionState.unavailable),
          ],
          onRequest: (_) => requests++,
        ),
      ),
    );

    await tester.tap(find.text('Camera'));
    await tester.tap(find.text('Contacts'));
    await tester.tap(find.text('Sensors'));
    expect(requests, 0);
    expect(find.text('Blocked'), findsOneWidget);
    expect(find.text('Not available on this device'), findsOneWidget);
  });

  testWidgets('busy disables the rows and the continue button', (tester) async {
    var requests = 0;
    var continues = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(
          items: [_row('Location', PiguiPermissionState.allow)],
          busy: true,
          onRequest: (_) => requests++,
          onContinue: () => continues++,
        ),
      ),
    );

    await tester.tap(find.text('Location'));
    await tester.tap(find.text('Continue'));
    expect(requests, 0);
    expect(continues, 0);
  });

  testWidgets('applying shows a spinner on the continue button', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(
          items: [_row('Location', PiguiPermissionState.allow)],
          applying: true,
        ),
      ),
    );

    // While applying, the button shows only the spinner, as in Rewards.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    final button = tester.widget<PiguiButton>(find.byType(PiguiButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('checking shows the loading view with the continue button off', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(rewardsBrand, _screen(items: const [], checking: true)),
    );

    expect(find.text('Checking...'), findsWidgets);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    final button = tester.widget<PiguiButton>(find.byType(PiguiButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('a failed check shows the error and retry calls onRetry', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _screen(items: const [], checkError: true, onRetry: () => retries++),
      ),
    );

    expect(find.text('Permission check failed'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('the title is a balanced text that keeps its words', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(rewardsBrand, _screen(items: const [], checkError: false)),
    );

    expect(find.byType(PiguiBalancedText), findsOneWidget);
    expect(find.text('Good things are waiting for you.'), findsOneWidget);
  });
}
