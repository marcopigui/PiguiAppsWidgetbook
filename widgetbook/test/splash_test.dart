import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';
import 'package:pigui_widgetbook/splash_preview_assets.dart';

import 'helpers.dart';

void main() {
  testWidgets('shows the brand label from the brand configuration', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedHost(
        scanBrand,
        PiguiSplashScreen(assets: rewardsSplashPreview, onFinished: () {}),
      ),
    );
    expect(find.text('Scan App'), findsOneWidget);
    // Let the logo timers finish so none is left pending.
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('shows the Rewards label on the Rewards brand', (tester) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiSplashScreen(assets: rewardsSplashPreview, onFinished: () {}),
      ),
    );
    expect(find.text('Rewards APP'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('finishes once and no later than the 4.5 s cap', (tester) async {
    var finished = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiSplashScreen(
          assets: rewardsSplashPreview,
          onFinished: () => finished++,
        ),
      ),
    );

    await tester.pump(const Duration(seconds: 5));
    expect(finished, 1);
  });

  testWidgets('reduced motion shows the still logo and finishes after 2.2 s', (
    tester,
  ) async {
    var finished = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: PiguiSplashScreen(
            assets: rewardsSplashPreview,
            onFinished: () => finished++,
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 2100));
    expect(finished, 0);
    await tester.pump(const Duration(milliseconds: 200));
    expect(finished, 1);
  });

  testWidgets('the logo has a semantic label', (tester) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: PiguiSplashLogo(
            assets: rewardsSplashPreview,
            color: rewardsBrand.logoColor,
            reduceMotion: true,
            onFinished: () {},
          ),
        ),
      ),
    );
    expect(find.bySemanticsLabel('Pigui logo'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('app assets are not recolored', (tester) async {
    await tester.pumpWidget(
      themedHost(
        scanBrand,
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: PiguiSplashScreen(
            onFinished: () {},
            assets: const PiguiSplashAssets(
              mobileVideo: 'assets/splash/pigui_logo.mp4',
              webVideo: 'assets/splash/pigui_logo_orange.mp4',
              still: 'assets/splash/pigui_logo.webp',
            ),
          ),
        ),
      ),
    );
    expect(find.byType(ColorFiltered), findsNothing);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('tinted assets are recolored to the brand', (tester) async {
    await tester.pumpWidget(
      themedHost(
        scanBrand,
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: PiguiSplashScreen(
            assets: rewardsSplashPreview,
            onFinished: () {},
          ),
        ),
      ),
    );
    expect(find.byType(ColorFiltered), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
