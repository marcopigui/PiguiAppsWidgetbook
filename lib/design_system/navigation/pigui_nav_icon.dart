import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';
import 'pigui_nav_destination.dart';

/// Icon of a destination with its counter, shared by the bottom bar and the
/// side menu. Not exported: apps use the destinations, not this widget.
class PiguiNavIcon extends StatelessWidget {
  const PiguiNavIcon({
    super.key,
    required this.destination,
    required this.size,
    required this.color,
  });

  final PiguiNavDestination destination;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final icon = destination.iconBuilder(color, size);
    final count = destination.badgeCount;
    if (count <= 0) return icon;

    final theme = PiguiTheme.of(context);
    final scale = theme.metrics.scale;
    final text = count > 99 ? '99+' : '$count';
    return Stack(
      clipBehavior: Clip.none,
      children: [
        icon,
        Positioned(
          top: -scale(4),
          right: -scale(8),
          child: Container(
            constraints: BoxConstraints(minWidth: scale(15)),
            height: scale(15),
            padding: EdgeInsets.symmetric(horizontal: scale(4)),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colors.error,
              borderRadius: BorderRadius.circular(scale(8)),
            ),
            child: Text(
              text,
              maxLines: 1,
              style: TextStyle(
                fontFamily: theme.brand.fontFamily,
                fontSize: theme.metrics.scaledFontSize(8),
                fontWeight: FontWeight.w600,
                height: 1,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
