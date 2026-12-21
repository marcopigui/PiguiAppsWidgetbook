import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';
import 'pigui_nav_destination.dart';
import 'pigui_nav_icon.dart';

/// Side menu of the web layout (Rewards' `HomeSideNav`).
///
/// Two widths, as in Rewards: [expandedWidth] with icon and label side by
/// side, and [compactWidth] with the label under the icon. [expanded] is set
/// by the shell from the available width.
///
/// Top of the menu: the brand header, logo + "pigui" + product name. It only
/// exists on web, so the mobile layout never shows it. Compact, it is the logo
/// alone.
///
/// Under the items: the greeting (a mascot and optional text). It only shows
/// when expanded, and it is hidden by passing a null [greetingImage]. Passing
/// a null [greetingText] keeps the mascot and hides the text.
///
/// [footer] is a slot: the app puts its profile card there. The library has no
/// session or user data.
///
/// Like Rewards, the values are not density-scaled: the side menu is only
/// shown on web.
class PiguiSideNav extends StatelessWidget {
  const PiguiSideNav({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.expanded,
    required this.logo,
    required this.productName,
    this.greetingImage,
    this.greetingText,
    this.footer,
  });

  static const double expandedWidth = 232;
  static const double compactWidth = 88;

  /// Height of the greeting image in the expanded menu (Rewards' `height: 76`).
  static const double greetingHeight = 76;

  final List<PiguiNavDestination> destinations;

  /// Index into [destinations] of the active destination, or null.
  final int? selectedIndex;

  final ValueChanged<int> onSelected;
  final bool expanded;

  /// Brand mark, shown at 36 px. Usually an app asset.
  final Widget logo;

  /// Product name under "pigui", for example "Rewards". Shown in uppercase and
  /// in [PiguiBrand.wordmarkColor], the same for every product.
  final String productName;

  /// Mascot shown above the footer when expanded. Null hides the greeting.
  final Widget? greetingImage;

  /// Text under the mascot. Null hides the text only.
  final String? greetingText;

  /// Below the greeting, at the bottom of the column (Rewards' profile card).
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final width = expanded ? expandedWidth : compactWidth;
    final pad = expanded ? 14.0 : 10.0;
    final showGreeting = expanded && greetingImage != null;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(right: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        right: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(pad, 24, pad, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _BrandHeader(
                logo: logo,
                productName: productName,
                expanded: expanded,
              ),
              if (expanded) ...[
                const SizedBox(height: 20),
                Divider(height: 1, color: colors.border),
                const SizedBox(height: 20),
              ] else
                const SizedBox(height: 40),
              for (final (index, destination) in destinations.indexed) ...[
                _SideItem(
                  destination: destination,
                  selected: index == selectedIndex,
                  expanded: expanded,
                  onTap: () => onSelected(index),
                ),
                const SizedBox(height: 6),
              ],
              const Spacer(),
              if (showGreeting) ...[
                _Greeting(image: greetingImage!, text: greetingText),
                const SizedBox(height: 16),
                Divider(height: 1, color: colors.border),
                const SizedBox(height: 12),
              ],
              ?footer,
            ],
          ),
        ),
      ),
    );
  }
}

/// Logo, and when expanded the "pigui" word with the product name under it.
class _BrandHeader extends StatelessWidget {
  const _BrandHeader({
    required this.logo,
    required this.productName,
    required this.expanded,
  });

  final Widget logo;
  final String productName;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final mark = SizedBox(width: 36, height: 36, child: logo);
    if (!expanded) return Center(child: mark);

    return Row(
      children: [
        const SizedBox(width: 6),
        mark,
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'pigui',
              style: TextStyle(
                fontFamily: theme.brand.fontFamily,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1,
                color: theme.colors.ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              productName.toUpperCase(),
              style: TextStyle(
                fontFamily: theme.brand.fontFamily,
                fontSize: 9,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.6,
                color: theme.brand.wordmarkColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// The mascot, and its text when there is one, centered above the footer.
class _Greeting extends StatelessWidget {
  const _Greeting({required this.image, required this.text});

  final Widget image;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    return Column(
      children: [
        SizedBox(
          height: PiguiSideNav.greetingHeight,
          child: FittedBox(fit: BoxFit.contain, child: image),
        ),
        if (text != null) ...[
          const SizedBox(height: 8),
          Text(
            text!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: theme.brand.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: theme.colors.label,
            ),
          ),
        ],
      ],
    );
  }
}

class _SideItem extends StatelessWidget {
  const _SideItem({
    required this.destination,
    required this.selected,
    required this.expanded,
    required this.onTap,
  });

  final PiguiNavDestination destination;
  final bool selected;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final radius = BorderRadius.circular(12);
    final labelStyle = TextStyle(
      fontFamily: theme.brand.fontFamily,
      fontSize: expanded ? 13 : 10,
      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
      color: selected ? colors.link : colors.mutedText,
    );
    final icon = PiguiNavIcon(
      destination: destination,
      size: 22,
      color: colors.action,
    );

    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      hint: destination.locked ? destination.lockedHint : null,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: selected ? colors.selectedSurface : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          hoverColor: colors.selectedSurface,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: expanded ? 14 : 4,
              vertical: expanded ? 12 : 10,
            ),
            child: expanded
                ? Row(
                    children: [
                      icon,
                      const SizedBox(width: 14),
                      Text(destination.label, style: labelStyle),
                    ],
                  )
                : Column(
                    children: [
                      icon,
                      const SizedBox(height: 4),
                      Text(
                        destination.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: labelStyle,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
