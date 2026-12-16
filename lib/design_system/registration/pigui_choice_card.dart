import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Selectable card, for example a verification method (email or SMS).
///
/// Selected cards take the selection surface and border. The whole card is the
/// tap target. Disabled cards are dimmed, but a selected one stays fully
/// visible.
class PiguiChoiceCard extends StatelessWidget {
  const PiguiChoiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.selected,
    required this.onTap,
    this.destination = '',
    this.enabled = true,
  });

  final IconData icon;
  final String title;

  /// Detail under the title, for example a masked email address. Empty hides it.
  final String destination;
  final bool selected;
  final bool enabled;

  /// Null disables the card.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final typography = theme.typography;
    final radius = BorderRadius.circular(14);
    final tappable = enabled && onTap != null;

    return Semantics(
      button: true,
      selected: selected,
      enabled: tappable,
      label: destination.isEmpty ? title : '$title, $destination',
      excludeSemantics: true,
      onTap: tappable ? onTap : null,
      child: Opacity(
        opacity: enabled || selected ? 1 : 0.5,
        child: Material(
          color: selected ? colors.selectedSurface : colors.background,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(
              color: selected ? colors.selectedBorder : colors.softBorder,
            ),
          ),
          child: InkWell(
            onTap: tappable ? onTap : null,
            borderRadius: radius,
            child: Container(
              constraints: const BoxConstraints(minHeight: 76),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colors.track,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, size: 18, color: colors.secondaryText),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: typography.body.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: colors.ink,
                          ),
                        ),
                        if (destination.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(destination, style: typography.caption),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    selected
                        ? Icons.check_rounded
                        : Icons.chevron_right_rounded,
                    size: 20,
                    color: colors.action,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
