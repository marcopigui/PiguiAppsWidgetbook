import 'package:flutter/material.dart';

import 'pigui_bottom_bar.dart';
import 'pigui_nav_destination.dart';
import 'pigui_side_nav.dart';

/// Main navigation frame: the bottom bar on mobile, the side menu on web
/// (Rewards' `BottomTabs` / `DesktopShell`).
///
/// The layout is chosen from the width available to this widget, not from the
/// device:
///
/// - Below 760: [PiguiBottomBar] under [body], which gets the rest of the
///   height.
/// - From 760: [PiguiSideNav] on the left and [body] gets the rest of the width.
///   The menu is expanded from 1150.
///
/// [body] is the app's content: its header, its tab stack, its router. The
/// shell does not own state, so [selectedIndex] and [onSelected] are the
/// app's; pass null for [selectedIndex] on screens outside the bar.
///
/// Set [showBottomBar] to false on a mobile screen that should not show the
/// bar (Rewards does not draw it over a store page). The side menu is kept on
/// web, as Rewards does.
class PiguiNavigationShell extends StatelessWidget {
  const PiguiNavigationShell({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.body,
    this.showBottomBar = true,
    required this.sideLogo,
    required this.sideProductName,
    this.sideGreetingImage,
    this.sideGreetingText,
    this.sideFooter,
  });

  /// Width from which the side menu replaces the bottom bar.
  static const double desktopBreakpoint = 760;

  /// Width from which the side menu shows its labels next to the icons.
  static const double wideBreakpoint = 1150;

  final List<PiguiNavDestination> destinations;
  final int? selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget body;
  final bool showBottomBar;

  /// Passed to [PiguiSideNav.logo]. Only the side menu shows it.
  final Widget sideLogo;

  /// Passed to [PiguiSideNav.productName].
  final String sideProductName;

  /// Passed to [PiguiSideNav.greetingImage]. Null hides the greeting.
  final Widget? sideGreetingImage;

  /// Passed to [PiguiSideNav.greetingText]. Null hides only the text.
  final String? sideGreetingText;

  /// Passed to [PiguiSideNav.footer].
  final Widget? sideFooter;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= desktopBreakpoint) {
          return Scaffold(
            body: Row(
              children: [
                PiguiSideNav(
                  destinations: destinations,
                  selectedIndex: selectedIndex,
                  onSelected: onSelected,
                  expanded: width >= wideBreakpoint,
                  logo: sideLogo,
                  productName: sideProductName,
                  greetingImage: sideGreetingImage,
                  greetingText: sideGreetingText,
                  footer: sideFooter,
                ),
                Expanded(child: body),
              ],
            ),
          );
        }
        return Scaffold(
          body: body,
          bottomNavigationBar: showBottomBar
              ? PiguiBottomBar(
                  destinations: destinations,
                  selectedIndex: selectedIndex,
                  onSelected: onSelected,
                )
              : null,
        );
      },
    );
  }
}
