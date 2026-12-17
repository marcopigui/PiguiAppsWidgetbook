import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/design_system/layout/pigui_entry_metrics.dart';

/// Pumps a probe that reads [PiguiEntryMetrics] under the given screen.
Future<PiguiEntryMetrics> _metricsFor(
  WidgetTester tester, {
  required Size size,
  required double dpr,
  double keyboard = 0,
}) async {
  late PiguiEntryMetrics metrics;
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(
        size: size,
        devicePixelRatio: dpr,
        viewInsets: EdgeInsets.only(bottom: keyboard),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Builder(
          builder: (context) {
            metrics = PiguiEntryMetrics.of(context);
            return const SizedBox();
          },
        ),
      ),
    ),
  );
  return metrics;
}

void main() {
  // Factor 1.0 (dpr 2.6): values are the Rewards base values.
  // Factor 3.5 / 2.6: every dimension is divided, as Rewards' scale() does.
  const fourth = 3.5 / 2.6;

  testWidgets('steps follow the height left after the keyboard', (
    tester,
  ) async {
    final tall = await _metricsFor(
      tester,
      size: const Size(400, 900),
      dpr: 2.6,
    );
    expect(tall.padding, 24);
    expect(tall.titleSize, 27);

    final shortWithKeyboard = await _metricsFor(
      tester,
      size: const Size(400, 800),
      dpr: 2.6,
      keyboard: 300, // 500 left: the smallest step
    );
    expect(shortWithKeyboard.padding, 12);
    expect(shortWithKeyboard.titleSize, 22);
    expect(shortWithKeyboard.mascot, 64);
  });

  testWidgets('dimensions and title are density-scaled like Rewards', (
    tester,
  ) async {
    final dense = await _metricsFor(
      tester,
      size: const Size(400, 900),
      dpr: 3.5,
    );
    expect(dense.padding, closeTo(24 / fourth, 1e-9));
    expect(dense.sectionGap, closeTo(28 / fourth, 1e-9));
    expect(dense.mascot, closeTo(128 / fourth, 1e-9));
    expect(dense.formWidth, closeTo(380 / fourth, 1e-9));
    expect(dense.titleSize, closeTo(27 / fourth, 1e-9));
  });
}
