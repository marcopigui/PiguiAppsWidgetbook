import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

/// Demo texts and assets. The app passes these in production; Widgetbook keeps
/// them here, with the logos and the mascot copied to `assets/brand/`.
const _greetingText = 'Good things come back';

/// Logo of one product, as the app would pass it to the side menu.
Widget _logo(String productId) => switch (productId) {
  'business' => SvgPicture.asset('assets/brand/business_logo.svg'),
  'scan' => Image.asset('assets/brand/scan_logo.png'),
  _ => Image.asset('assets/brand/rewards_logo.png'),
};

Widget _mascot() => Image.asset('assets/brand/greeting.png');

/// Product name shown under "pigui" for each brand.
String _productName(PiguiBrand brand) => brand.displayName.split(' ').last;

/// Demo destinations. The library takes them from the app; these are the
/// Rewards and Business sets, with Material icons instead of the apps' glyphs.
List<PiguiNavDestination> _rewardsDestinations({
  int badge = 0,
  bool favoritesLocked = false,
}) => [
  PiguiNavDestination(label: 'Home', iconBuilder: _icon(Icons.home_rounded)),
  PiguiNavDestination(label: 'Stores', iconBuilder: _icon(Icons.storefront)),
  PiguiNavDestination(
    label: 'Map',
    iconBuilder: _icon(Icons.map),
    elevated: true,
  ),
  PiguiNavDestination(
    label: 'QR',
    iconBuilder: _icon(Icons.qr_code_2),
    badgeCount: badge,
  ),
  PiguiNavDestination(
    label: 'Favorites',
    iconBuilder: _icon(Icons.favorite),
    locked: favoritesLocked,
    lockedHint: favoritesLocked ? 'Sign in required' : null,
  ),
];

List<PiguiNavDestination> _businessDestinations({int notifications = 3}) => [
  PiguiNavDestination(label: 'Actions', iconBuilder: _icon(Icons.bolt)),
  PiguiNavDestination(label: 'Insights', iconBuilder: _icon(Icons.insights)),
  PiguiNavDestination(
    label: 'Call Pigui',
    iconBuilder: _icon(Icons.phone),
    elevated: true,
  ),
  PiguiNavDestination(
    label: 'Notifications',
    iconBuilder: _icon(Icons.notifications),
    badgeCount: notifications,
  ),
  PiguiNavDestination(label: 'Profile', iconBuilder: _icon(Icons.person)),
];

Widget Function(Color, double) _icon(IconData data) =>
    (color, size) => Icon(data, color: color, size: size);

/// Use cases of the main navigation: the shell, the bottom bar, the side menu
/// and the brands side by side.
List<WidgetbookUseCase> navigationUseCases() => [
  WidgetbookUseCase(
    name: 'Shell',
    builder: (context) {
      final showBottomBar = context.knobs.boolean(
        label: 'Show bottom bar',
        initialValue: true,
      );
      final showGreeting = context.knobs.boolean(
        label: 'Show greeting',
        initialValue: true,
      );
      final showGreetingText = context.knobs.boolean(
        label: 'Show greeting text',
        initialValue: true,
      );
      return _ShellDemo(
        showBottomBar: showBottomBar,
        showGreeting: showGreeting,
        showGreetingText: showGreetingText,
      );
    },
  ),
  WidgetbookUseCase(
    name: 'Bottom bar: Rewards',
    builder: (context) => _BarFrame(
      child: PiguiBottomBar(
        destinations: _rewardsDestinations(badge: 2),
        selectedIndex: 0,
        onSelected: (_) {},
      ),
    ),
  ),
  WidgetbookUseCase(
    name: 'Bottom bar: Business',
    builder: (context) => _BarFrame(
      child: PiguiBottomBar(
        destinations: _businessDestinations(),
        selectedIndex: 2,
        onSelected: (_) {},
      ),
    ),
  ),
  WidgetbookUseCase(
    name: 'Bottom bar: states',
    builder: (context) => _BarFrame(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PiguiBottomBar(
            destinations: _rewardsDestinations(favoritesLocked: true),
            selectedIndex: null,
            onSelected: (_) {},
          ),
          const SizedBox(height: 24),
          PiguiBottomBar(
            destinations: _rewardsDestinations(badge: 150),
            selectedIndex: 3,
            onSelected: (_) {},
          ),
        ],
      ),
    ),
  ),
  WidgetbookUseCase(
    name: 'Side menu: greeting with text',
    builder: (context) =>
        const _SideFrame(child: _ThemedSideNav(expanded: true)),
  ),
  WidgetbookUseCase(
    name: 'Side menu: greeting without text',
    builder: (context) => const _SideFrame(
      child: _ThemedSideNav(expanded: true, showGreetingText: false),
    ),
  ),
  WidgetbookUseCase(
    name: 'Side menu: no greeting',
    builder: (context) => const _SideFrame(
      child: _ThemedSideNav(expanded: true, showGreeting: false),
    ),
  ),
  WidgetbookUseCase(
    name: 'Side menu: compact',
    builder: (context) =>
        const _SideFrame(child: _ThemedSideNav(expanded: false)),
  ),
  WidgetbookUseCase(
    name: 'Compare brands: side menu',
    builder: (context) => SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          for (final brand in piguiBrands)
            SizedBox(
              width: PiguiSideNav.expandedWidth,
              height: 640,
              child: Theme(
                data: buildPiguiTheme(brand),
                child: Builder(
                  builder: (context) => PiguiSideNav(
                    destinations: brand.id == 'business'
                        ? _businessDestinations()
                        : _rewardsDestinations(badge: 2),
                    selectedIndex: 0,
                    onSelected: (_) {},
                    expanded: true,
                    logo: _logo(brand.id),
                    productName: _productName(brand),
                    greetingImage: _mascot(),
                    greetingText: _greetingText,
                    footer: const _ProfileSlot(),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  ),
  WidgetbookUseCase(
    name: 'Compare brands: bottom bar',
    builder: (context) => SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          for (final brand in piguiBrands)
            SizedBox(
              width: 390,
              height: 130,
              child: Theme(
                data: buildPiguiTheme(brand),
                child: Builder(
                  builder: (context) => Scaffold(
                    backgroundColor: PiguiTheme.of(context).colors.canvas,
                    body: Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          brand.displayName,
                          style: PiguiTheme.of(context).typography.title,
                        ),
                      ),
                    ),
                    bottomNavigationBar: PiguiBottomBar(
                      destinations: brand.id == 'business'
                          ? _businessDestinations()
                          : _rewardsDestinations(badge: 2),
                      selectedIndex: 0,
                      onSelected: (_) {},
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  ),
];

/// Lays a bar out at the bottom of the preview, as the app does.
class _BarFrame extends StatelessWidget {
  const _BarFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const SizedBox.expand(), bottomNavigationBar: child);
  }
}

/// Gives the side menu the height it has in the app.
class _SideFrame extends StatelessWidget {
  const _SideFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: SizedBox(height: 640, child: child),
    );
  }
}

PiguiBrand _activeBrand(BuildContext context) => PiguiTheme.of(context).brand;

String _activeBrandId(BuildContext context) => _activeBrand(context).id;

/// Side menu that follows the Widgetbook theme: its logo, product name and
/// destinations belong to the active product.
class _ThemedSideNav extends StatelessWidget {
  const _ThemedSideNav({
    required this.expanded,
    this.showGreeting = true,
    this.showGreetingText = true,
  });

  final bool expanded;
  final bool showGreeting;
  final bool showGreetingText;

  @override
  Widget build(BuildContext context) {
    final brand = _activeBrand(context);
    return PiguiSideNav(
      destinations: brand.id == 'business'
          ? _businessDestinations()
          : _rewardsDestinations(badge: 2),
      selectedIndex: 0,
      onSelected: (_) {},
      expanded: expanded,
      logo: _logo(brand.id),
      productName: _productName(brand),
      greetingImage: showGreeting ? _mascot() : null,
      greetingText: showGreeting && showGreetingText ? _greetingText : null,
      footer: const _ProfileSlot(),
    );
  }
}

class _ShellDemo extends StatefulWidget {
  const _ShellDemo({
    required this.showBottomBar,
    required this.showGreeting,
    required this.showGreetingText,
  });

  final bool showBottomBar;
  final bool showGreeting;
  final bool showGreetingText;

  @override
  State<_ShellDemo> createState() => _ShellDemoState();
}

class _ShellDemoState extends State<_ShellDemo> {
  int _selected = 0;

  static const _names = ['Home', 'Stores', 'Map', 'QR', 'Favorites'];

  @override
  Widget build(BuildContext context) {
    return PiguiNavigationShell(
      destinations: _rewardsDestinations(badge: 2),
      selectedIndex: _selected,
      onSelected: (index) => setState(() => _selected = index),
      showBottomBar: widget.showBottomBar,
      sideLogo: _logo(_activeBrandId(context)),
      sideProductName: _productName(_activeBrand(context)),
      sideGreetingImage: widget.showGreeting ? _mascot() : null,
      sideGreetingText: widget.showGreeting && widget.showGreetingText
          ? _greetingText
          : null,
      sideFooter: const _ProfileSlot(),
      body: Builder(
        builder: (context) {
          final theme = PiguiTheme.of(context);
          return ColoredBox(
            color: theme.colors.canvas,
            child: Center(
              child: Text(_names[_selected], style: theme.typography.title),
            ),
          );
        },
      ),
    );
  }
}

/// Demo profile card for the side menu's footer slot. It takes the width the
/// menu gives it: the avatar alone when the menu is compact, avatar and name
/// when it is expanded.
class _ProfileSlot extends StatelessWidget {
  const _ProfileSlot();

  /// Below this width the name does not fit next to the avatar.
  static const double _nameMinWidth = 120;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final avatar = CircleAvatar(
      radius: 17,
      backgroundColor: theme.colors.selectedSurface,
      child: Icon(Icons.person, size: 18, color: theme.colors.action),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < _nameMinWidth) {
          return Center(child: avatar);
        }
        return Row(
          children: [
            avatar,
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Guest',
                style: TextStyle(
                  fontFamily: theme.brand.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.colors.ink,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
