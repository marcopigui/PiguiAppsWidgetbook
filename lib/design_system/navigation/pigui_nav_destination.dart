import 'package:flutter/widgets.dart';

/// One entry of the main navigation: a tab in the bottom bar or a row in the
/// side menu.
///
/// The library does not know what the destinations are. Each app passes its
/// own list, so Rewards (Home, Stores, Map, QR, Favorites) and Business
/// (Actions, Insights, Call Pigui, Notifications, Profile) share one widget.
@immutable
class PiguiNavDestination {
  const PiguiNavDestination({
    required this.label,
    required this.iconBuilder,
    this.badgeCount = 0,
    this.elevated = false,
    this.locked = false,
    this.lockedHint,
  });

  /// Visible text and screen-reader label.
  final String label;

  /// Draws the icon in [color] at [size]. The app chooses the icon set, so
  /// Rewards can keep its solid glyphs and Business its own.
  final Widget Function(Color color, double size) iconBuilder;

  /// Counter shown over the icon. Zero hides it; above 99 it reads "99+".
  final int badgeCount;

  /// Draws the destination as the raised circular button of the bottom bar
  /// (Rewards' Map). Ignored by the side menu.
  final bool elevated;

  /// The user cannot open this destination yet (for example, a guest). The
  /// library only shows it; the app decides what a tap does.
  final bool locked;

  /// Read by screen readers when [locked] is true, before the user taps.
  final String? lockedHint;
}
