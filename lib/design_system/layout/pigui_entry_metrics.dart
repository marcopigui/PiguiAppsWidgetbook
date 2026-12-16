import 'package:flutter/material.dart';

/// Spacing and title size for the available height, in four steps, as in
/// Rewards' `EntryFlowMetrics`. Values are logical pixels.
///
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

  /// Title size.
  final double titleSize;

  /// Measured from the height left after the keyboard.
  static PiguiEntryMetrics of(BuildContext context) {
    final height =
        MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom;
    if (height <= 500) {
      return const PiguiEntryMetrics._(
        padding: 12,
        sectionGap: 16,
        fieldGap: 8,
        mascot: 64,
        heroGap: 6,
        titleSize: 22,
      );
    }
    if (height <= 600) {
      return const PiguiEntryMetrics._(
        padding: 16,
        sectionGap: 20,
        fieldGap: 10,
        mascot: 88,
        heroGap: 8,
        titleSize: 24,
      );
    }
    if (height <= 700) {
      return const PiguiEntryMetrics._(
        padding: 20,
        sectionGap: 24,
        fieldGap: 12,
        mascot: 104,
        heroGap: 10,
        titleSize: 25,
      );
    }
    return const PiguiEntryMetrics._(
      padding: 24,
      sectionGap: 28,
      fieldGap: 16,
      mascot: 128,
      heroGap: 12,
      titleSize: 27,
    );
  }
}
