import 'package:flutter/material.dart';

import '../theme/pigui_scaled_metrics.dart';

/// Spacing and title size for the available height, in four steps, as in
/// Rewards' `EntryFlowMetrics`.
///
/// Every value is already density-scaled (see [PiguiScaledMetrics]), as in
/// Rewards, and the steps are chosen from the height left after the keyboard.
/// Used by the entry screens (permissions, login, registration) so they share
/// one rhythm.
@immutable
class PiguiEntryMetrics {
  const PiguiEntryMetrics._({
    required this.padding,
    required this.sectionGap,
    required this.fieldGap,
    required this.mascot,
    required this.heroGap,
    required this.titleSize,
    required this.formWidth,
  });

  /// Side margin of the composition.
  final double padding;

  /// Between blocks: header to fields, fields to buttons.
  final double sectionGap;

  /// Between one field and the next.
  final double fieldGap;

  /// Height of the illustration above the title.
  final double mascot;

  /// Between the illustration and the title.
  final double heroGap;

  /// Title font size, already scaled.
  final double titleSize;

  /// Maximum width of the form column (Rewards' `--flow-width`, 380).
  final double formWidth;

  /// Measured from the height left after the keyboard.
  static PiguiEntryMetrics of(BuildContext context) {
    final s = PiguiScaledMetrics.of(context);
    final height =
        MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom;
    final formWidth = s.scale(380);

    if (height <= 500) {
      return PiguiEntryMetrics._(
        padding: s.scale(12),
        sectionGap: s.scale(16),
        fieldGap: s.scale(8),
        mascot: s.scale(64),
        heroGap: s.scale(6),
        titleSize: s.scaledFontSize(22),
        formWidth: formWidth,
      );
    }
    if (height <= 600) {
      return PiguiEntryMetrics._(
        padding: s.scale(16),
        sectionGap: s.scale(20),
        fieldGap: s.scale(10),
        mascot: s.scale(88),
        heroGap: s.scale(8),
        titleSize: s.scaledFontSize(24),
        formWidth: formWidth,
      );
    }
    if (height <= 700) {
      return PiguiEntryMetrics._(
        padding: s.scale(20),
        sectionGap: s.scale(24),
        fieldGap: s.scale(12),
        mascot: s.scale(104),
        heroGap: s.scale(10),
        titleSize: s.scaledFontSize(25),
        formWidth: formWidth,
      );
    }
    return PiguiEntryMetrics._(
      padding: s.scale(24),
      sectionGap: s.scale(28),
      fieldGap: s.scale(16),
      mascot: s.scale(128),
      heroGap: s.scale(12),
      titleSize: s.scaledFontSize(27),
      formWidth: formWidth,
    );
  }
}
