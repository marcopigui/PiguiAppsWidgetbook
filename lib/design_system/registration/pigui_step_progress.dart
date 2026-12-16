import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Progress bar of the registration flow: one segment per step, filled up to
/// [step]. The color change animates over 200 ms, as in Rewards.
class PiguiStepProgress extends StatelessWidget {
  const PiguiStepProgress({
    super.key,
    required this.step,
    required this.total,
    required this.semanticsLabel,
  }) : assert(total > 0),
       assert(step >= 0 && step <= total);

  /// Completed steps, from 0 to [total].
  final int step;
  final int total;

  /// Read to screen readers, for example "Create account, step 2 of 5".
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final colors = PiguiTheme.of(context).colors;

    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: Row(
        children: [
          for (var index = 0; index < total; index++) ...[
            if (index > 0) const SizedBox(width: 5),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 3,
                decoration: BoxDecoration(
                  color: index < step ? colors.action : colors.track,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
