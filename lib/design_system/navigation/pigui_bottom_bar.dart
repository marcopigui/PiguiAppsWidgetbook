import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';
import 'pigui_nav_destination.dart';
import 'pigui_nav_icon.dart';

/// Bottom navigation bar of the mobile layout (Rewards' `HomeTabBar`, Business'
/// `PiguiNav`).
///
/// Destinations share the width in equal slots. The active one has a pill
/// behind it and an accent label. A destination marked [PiguiNavDestination.elevated]
/// is drawn as a raised disc that sticks out above the bar.
///
/// [selectedIndex] may be null when no destination is active, for screens
/// that are not part of the bar (Rewards' Profile, a store page).
///
/// The bar takes its place in the layout (it is not drawn over the content),
/// and it keeps the white background under the system's bottom inset.
class PiguiBottomBar extends StatelessWidget {
  const PiguiBottomBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<PiguiNavDestination> destinations;

  /// Index into [destinations] of the active destination, or null.
  final int? selectedIndex;

  final ValueChanged<int> onSelected;

  /// Height of the row of slots, before scaling (Rewards' `scale(66)`).
  static const double _rowHeight = 66;

  /// How far the elevated disc rises above the row (Rewards' `-25`, minus the
  /// 6 of the row's top padding, which is where the disc starts).
  static const double _discRise = 25;
  static const double _discSize = 58;
  static const double _discBorder = 5;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final scale = theme.metrics.scale;
    final colors = theme.colors;
    final hasElevated = destinations.any((d) => d.elevated);
    // Room for the disc above the row, so the content is not drawn under it.
    final rise = hasElevated ? scale(_discRise - 6) : 0.0;

    return ColoredBox(
      color: colors.background,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(top: rise),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.background,
              border: Border(top: BorderSide(color: colors.softBorder)),
              boxShadow: [
                BoxShadow(
                  color: colors.ink.withValues(alpha: 0.04),
                  offset: const Offset(0, -3),
                  blurRadius: 12,
                ),
              ],
            ),
            child: SizedBox(
              height: scale(_rowHeight),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  scale(6),
                  scale(6),
                  scale(6),
                  scale(4),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (index, destination)
                        in destinations.indexed) ...[
                      if (index > 0) SizedBox(width: scale(2)),
                      Expanded(
                        child: _BarSlot(
                          destination: destination,
                          selected: index == selectedIndex,
                          discRise: scale(_discRise),
                          discSize: scale(_discSize),
                          discBorder: scale(_discBorder),
                          onTap: () => onSelected(index),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One slot of the bar: a flat tab, or the raised disc when elevated.
class _BarSlot extends StatelessWidget {
  const _BarSlot({
    required this.destination,
    required this.selected,
    required this.discRise,
    required this.discSize,
    required this.discBorder,
    required this.onTap,
  });

  final PiguiNavDestination destination;
  final bool selected;
  final double discRise;
  final double discSize;
  final double discBorder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      hint: destination.locked ? destination.lockedHint : null,
      excludeSemantics: true,
      onTap: onTap,
      child: destination.elevated
          ? _ElevatedSlot(
              destination: destination,
              selected: selected,
              rise: discRise,
              size: discSize,
              border: discBorder,
              onTap: onTap,
            )
          : _FlatSlot(
              destination: destination,
              selected: selected,
              onTap: onTap,
            ),
    );
  }
}

TextStyle _labelStyle(PiguiTheme theme, {required bool selected}) {
  return TextStyle(
    fontFamily: theme.brand.fontFamily,
    fontSize: theme.metrics.scaledFontSize(9),
    fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
    letterSpacing: -0.15,
    height: 1.25,
    color: selected ? theme.colors.link : theme.colors.mutedText,
  );
}

/// The label keeps its size when the user raises the system text size, up to
/// the point where it still fits the bar (Rewards caps it at 1.3).
TextScaler _cappedTextScaler(BuildContext context) {
  return MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
}

class _FlatSlot extends StatelessWidget {
  const _FlatSlot({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final PiguiNavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final scale = theme.metrics.scale;
    final radius = BorderRadius.circular(scale(12));
    final colors = theme.colors;

    return AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 160),
      decoration: BoxDecoration(
        color: selected ? colors.selectedSurface : Colors.transparent,
        borderRadius: radius,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          splashColor: colors.selectedSurface,
          highlightColor: colors.selectedSurface,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: scale(2)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PiguiNavIcon(
                  destination: destination,
                  size: scale(21),
                  color: colors.action,
                ),
                SizedBox(height: scale(4)),
                Text(
                  destination.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                  textScaler: _cappedTextScaler(context),
                  style: _labelStyle(theme, selected: selected),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ElevatedSlot extends StatelessWidget {
  const _ElevatedSlot({
    required this.destination,
    required this.selected,
    required this.rise,
    required this.size,
    required this.border,
    required this.onTap,
  });

  final PiguiNavDestination destination;
  final bool selected;
  final double rise;
  final double size;
  final double border;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final scale = theme.metrics.scale;
    final colors = theme.colors;
    final disabledAnimations = MediaQuery.disableAnimationsOf(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The disc rises above the slot; the slot itself stays in the row.
          Positioned(
            top: -rise,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedContainer(
                duration: disabledAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 160),
                width: size,
                height: size,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? colors.selectedSurface : colors.track,
                  border: Border.all(color: colors.background, width: border),
                  boxShadow: [
                    BoxShadow(
                      color: colors.ink.withValues(alpha: 0.04),
                      offset: const Offset(0, -2),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: PiguiNavIcon(
                  destination: destination,
                  size: scale(25),
                  color: colors.action,
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: scale(6),
            child: Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              textAlign: TextAlign.center,
              textScaler: _cappedTextScaler(context),
              style: _labelStyle(theme, selected: selected),
            ),
          ),
        ],
      ),
    );
  }
}
