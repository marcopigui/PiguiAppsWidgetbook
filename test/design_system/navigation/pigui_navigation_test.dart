import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/brands.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/navigation/pigui_bottom_bar.dart';
import 'package:pigui_apps_widgetbook/design_system/navigation/pigui_nav_destination.dart';
import 'package:pigui_apps_widgetbook/design_system/navigation/pigui_navigation_shell.dart';
import 'package:pigui_apps_widgetbook/design_system/navigation/pigui_side_nav.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_theme.dart';

Widget _icon(Color color, double size) =>
    Icon(Icons.circle, color: color, size: size);

final _rewardsTabs = [
  PiguiNavDestination(label: 'Home', iconBuilder: _icon),
  PiguiNavDestination(label: 'Stores', iconBuilder: _icon),
  PiguiNavDestination(label: 'Map', iconBuilder: _icon, elevated: true),
  PiguiNavDestination(label: 'QR', iconBuilder: _icon),
  PiguiNavDestination(label: 'Favorites', iconBuilder: _icon),
];

/// Hosts [child] with the brand theme and a surface of [width] x [height]
/// logical pixels.
Future<void> _pump(
  WidgetTester tester,
  PiguiBrand brand,
  Widget child, {
  double width = 390,
  double height = 844,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(theme: buildPiguiTheme(brand), home: child),
  );
}

void main() {
  testWidgets('reports the tapped index, in bar order', (tester) async {
    final taps = <int>[];
    await _pump(
      tester,
      rewardsBrand,
      Scaffold(
        bottomNavigationBar: PiguiBottomBar(
          destinations: _rewardsTabs,
          selectedIndex: 0,
          onSelected: taps.add,
        ),
      ),
    );

    for (final label in ['Home', 'Stores', 'Map', 'QR', 'Favorites']) {
      await tester.tap(find.text(label));
    }
    expect(taps, [0, 1, 2, 3, 4]);
  });

  testWidgets('marks only the selected destination as selected', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _pump(
      tester,
      rewardsBrand,
      Scaffold(
        bottomNavigationBar: PiguiBottomBar(
          destinations: _rewardsTabs,
          selectedIndex: 3,
          onSelected: (_) {},
        ),
      ),
    );

    expect(
      tester.getSemantics(find.bySemanticsLabel('QR')),
      matchesSemantics(
        label: 'QR',
        isButton: true,
        isSelected: true,
        hasTapAction: true,
        hasSelectedState: true,
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Home')),
      matchesSemantics(
        label: 'Home',
        isButton: true,
        isSelected: false,
        hasTapAction: true,
        hasSelectedState: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('no destination is selected when selectedIndex is null', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _pump(
      tester,
      rewardsBrand,
      Scaffold(
        bottomNavigationBar: PiguiBottomBar(
          destinations: _rewardsTabs,
          selectedIndex: null,
          onSelected: (_) {},
        ),
      ),
    );

    for (final label in ['Home', 'Stores', 'Map', 'QR', 'Favorites']) {
      expect(
        tester.getSemantics(find.bySemanticsLabel(label)),
        matchesSemantics(
          label: label,
          isButton: true,
          isSelected: false,
          hasTapAction: true,
          hasSelectedState: true,
        ),
      );
    }
    handle.dispose();
  });

  testWidgets('shows the counter and caps it at 99+', (tester) async {
    await _pump(
      tester,
      rewardsBrand,
      Scaffold(
        bottomNavigationBar: PiguiBottomBar(
          destinations: [
            PiguiNavDestination(
              label: 'Actions',
              iconBuilder: _icon,
              badgeCount: 3,
            ),
            PiguiNavDestination(
              label: 'Alerts',
              iconBuilder: _icon,
              badgeCount: 150,
            ),
          ],
          selectedIndex: 0,
          onSelected: (_) {},
        ),
      ),
    );

    expect(find.text('3'), findsOneWidget);
    expect(find.text('99+'), findsOneWidget);
  });

  testWidgets('a locked destination announces its hint', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(
      tester,
      rewardsBrand,
      Scaffold(
        bottomNavigationBar: PiguiBottomBar(
          destinations: [
            PiguiNavDestination(
              label: 'Favorites',
              iconBuilder: _icon,
              locked: true,
              lockedHint: 'Sign in required',
            ),
          ],
          selectedIndex: null,
          onSelected: (_) {},
        ),
      ),
    );

    expect(
      tester.getSemantics(find.bySemanticsLabel('Favorites')),
      matchesSemantics(
        label: 'Favorites',
        hint: 'Sign in required',
        isButton: true,
        isSelected: false,
        hasTapAction: true,
        hasSelectedState: true,
      ),
    );
    handle.dispose();
  });

  for (final brand in piguiBrands) {
    testWidgets('${brand.id}: selected label takes the brand link color', (
      tester,
    ) async {
      await _pump(
        tester,
        brand,
        Scaffold(
          bottomNavigationBar: PiguiBottomBar(
            destinations: _rewardsTabs,
            selectedIndex: 0,
            onSelected: (_) {},
          ),
        ),
      );
      final selected = tester.widget<Text>(find.text('Home'));
      final other = tester.widget<Text>(find.text('Stores'));
      expect(selected.style?.color, brand.colors.link);
      expect(other.style?.color, brand.colors.mutedText);
    });
  }

  testWidgets('switching the brand in the same tree repaints the colors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Widget app(PiguiBrand brand) => MaterialApp(
      theme: buildPiguiTheme(brand),
      home: Scaffold(
        bottomNavigationBar: PiguiBottomBar(
          destinations: _rewardsTabs,
          selectedIndex: 0,
          onSelected: (_) {},
        ),
      ),
    );

    for (final brand in piguiBrands) {
      await tester.pumpWidget(app(brand));
      // MaterialApp animates the theme change (200 ms); wait for it to end.
      await tester.pumpAndSettle();
      final selected = tester.widget<Text>(find.text('Home'));
      expect(selected.style?.color, brand.colors.link, reason: brand.id);
    }
  });

  group('PiguiNavigationShell layout', () {
    Widget shell({bool showBottomBar = true}) => PiguiNavigationShell(
      destinations: _rewardsTabs,
      selectedIndex: 0,
      onSelected: (_) {},
      showBottomBar: showBottomBar,
      body: const SizedBox.expand(),
      sideLogo: const SizedBox.shrink(),
      sideProductName: 'Rewards',
    );

    testWidgets('uses the bottom bar below 760 px', (tester) async {
      await _pump(tester, rewardsBrand, shell(), width: 759, height: 900);
      expect(find.byType(PiguiBottomBar), findsOneWidget);
      expect(find.byType(PiguiSideNav), findsNothing);
    });

    testWidgets('uses the side menu from 760 px, compact', (tester) async {
      await _pump(tester, rewardsBrand, shell(), width: 760, height: 900);
      expect(find.byType(PiguiBottomBar), findsNothing);
      expect(
        tester.widget<PiguiSideNav>(find.byType(PiguiSideNav)).expanded,
        isFalse,
      );
    });

    testWidgets('expands the side menu from 1150 px', (tester) async {
      await _pump(tester, rewardsBrand, shell(), width: 1150, height: 900);
      expect(
        tester.widget<PiguiSideNav>(find.byType(PiguiSideNav)).expanded,
        isTrue,
      );
    });

    testWidgets('showBottomBar false hides the bar on mobile', (tester) async {
      await _pump(
        tester,
        rewardsBrand,
        shell(showBottomBar: false),
        width: 390,
        height: 844,
      );
      expect(find.byType(PiguiBottomBar), findsNothing);
    });

    testWidgets('keeps the side menu on web when showBottomBar is false', (
      tester,
    ) async {
      await _pump(
        tester,
        rewardsBrand,
        shell(showBottomBar: false),
        width: 1280,
        height: 900,
      );
      expect(find.byType(PiguiSideNav), findsOneWidget);
    });

    testWidgets('bottom bar slots are at least 48 px tall', (tester) async {
      await _pump(tester, rewardsBrand, shell(), width: 390, height: 844);
      // The four flat tabs are InkWells; the elevated one is a GestureDetector
      // whose disc is 58 px, above the 48 px minimum.
      final slots = find.descendant(
        of: find.byType(PiguiBottomBar),
        matching: find.byType(InkWell),
      );
      expect(slots, findsNWidgets(4));
      for (var i = 0; i < 4; i++) {
        expect(
          tester.getSize(slots.at(i)).height,
          greaterThanOrEqualTo(48),
          reason: 'slot $i',
        );
      }
    });
  });

  group('PiguiSideNav header and greeting', () {
    Widget sideNav({
      bool expanded = true,
      Widget? greetingImage,
      String? greetingText,
      String productName = 'Rewards',
    }) {
      return Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            height: 700,
            child: PiguiSideNav(
              destinations: _rewardsTabs,
              selectedIndex: 0,
              onSelected: (_) {},
              expanded: expanded,
              logo: const SizedBox.shrink(),
              productName: productName,
              greetingImage: greetingImage,
              greetingText: greetingText,
              footer: const Text('FOOTER'),
            ),
          ),
        ),
      );
    }

    const mascot = Text('MASCOT');
    const greeting = 'Good things come back';

    testWidgets('expanded shows "pigui" and the uppercase product name', (
      tester,
    ) async {
      await _pump(tester, rewardsBrand, sideNav(), width: 1280, height: 900);
      expect(find.text('pigui'), findsOneWidget);
      expect(find.text('REWARDS'), findsOneWidget);
      expect(
        tester.widget<Text>(find.text('REWARDS')).style?.color,
        rewardsBrand.wordmarkColor,
      );
    });

    for (final brand in piguiBrands) {
      testWidgets('${brand.id}: product name uses the brand wordmark color', (
        tester,
      ) async {
        final product = brand.displayName.split(' ').last;
        await _pump(
          tester,
          brand,
          sideNav(productName: product),
          width: 1280,
          height: 900,
        );
        final name = product.toUpperCase();
        expect(find.text(name), findsOneWidget);
        expect(
          tester.widget<Text>(find.text(name)).style?.color,
          brand.wordmarkColor,
        );
      });
    }

    testWidgets('compact shows no brand words', (tester) async {
      await _pump(
        tester,
        rewardsBrand,
        sideNav(expanded: false),
        width: 1024,
        height: 768,
      );
      expect(find.text('pigui'), findsNothing);
      expect(find.text('REWARDS'), findsNothing);
    });

    testWidgets('mascot and text show when both are given', (tester) async {
      await _pump(
        tester,
        rewardsBrand,
        sideNav(greetingImage: mascot, greetingText: greeting),
        width: 1280,
        height: 900,
      );
      expect(find.text('MASCOT'), findsOneWidget);
      expect(find.text(greeting), findsOneWidget);
    });

    testWidgets('null greetingText keeps the mascot and hides the text', (
      tester,
    ) async {
      await _pump(
        tester,
        rewardsBrand,
        sideNav(greetingImage: mascot),
        width: 1280,
        height: 900,
      );
      expect(find.text('MASCOT'), findsOneWidget);
      expect(find.text(greeting), findsNothing);
    });

    testWidgets('null greetingImage hides the whole greeting', (tester) async {
      await _pump(
        tester,
        rewardsBrand,
        sideNav(greetingText: greeting),
        width: 1280,
        height: 900,
      );
      expect(find.text('MASCOT'), findsNothing);
      expect(find.text(greeting), findsNothing);
    });

    testWidgets('greeting is not drawn when compact', (tester) async {
      await _pump(
        tester,
        rewardsBrand,
        sideNav(expanded: false, greetingImage: mascot, greetingText: greeting),
        width: 1024,
        height: 768,
      );
      expect(find.text('MASCOT'), findsNothing);
      expect(find.text(greeting), findsNothing);
      expect(find.text('FOOTER'), findsOneWidget);
    });
  });
}
