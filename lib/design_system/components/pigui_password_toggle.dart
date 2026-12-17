import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/pigui_theme.dart';

/// Button that shows or hides a password. Its label says what will happen,
/// not what is shown now.
class PiguiPasswordToggle extends StatelessWidget {
  const PiguiPasswordToggle({
    super.key,
    required this.obscured,
    required this.onChanged,
    required this.showLabel,
    required this.hideLabel,
  });

  final bool obscured;
  final VoidCallback onChanged;
  final String showLabel;
  final String hideLabel;

  @override
  Widget build(BuildContext context) {
    final colors = PiguiTheme.of(context).colors;
    final label = obscured ? showLabel : hideLabel;

    return Semantics(
      button: true,
      label: label,
      child: SizedBox.square(
        dimension: 48,
        child: IconButton(
          onPressed: () {
            HapticFeedback.selectionClick();
            onChanged();
          },
          tooltip: label,
          icon: Icon(
            obscured
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: colors.mutedText,
            size: PiguiTheme.of(context).metrics.scale(20),
          ),
        ),
      ),
    );
  }
}
