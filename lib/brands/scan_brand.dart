import 'package:flutter/material.dart';

import '../design_system/theme/pigui_brand.dart';

/// Pigui Scan. Teal `#3FA7A8` is the brand color and the action color, as
/// decided for this library.
///
/// Neutral tones (ink, border, error, muted text) come from
/// `lib/ui/startup_design.dart` and `lib/ui/widgets/pigui_text_field.dart` in
/// app-pigui-scanapp, read before the repo was marked obsolete.
///
/// Tones marked DERIVED are teal variants or neutrals not in that source.
/// They must be checked on screen before the Scan theme is approved.
const PiguiBrand scanBrand = PiguiBrand(
  id: 'scan',
  displayName: 'Pigui Scan',
  accent: Color(0xFF3FA7A8),
  logoColor: Color(0xFF3FA7A8), // DERIVED: validate on screen
  splashLabel: 'Scan App',
  wordmarkColor: Color(0xFF3FA7A8),
  colors: PiguiColors(
    action: Color(0xFF3FA7A8),
    actionPressed: Color(0xFF2F8687), // DERIVED: teal, darker
    ink: Color(0xFF1B2744),
    label: Color(0xFF2F8687), // DERIVED: teal variant
    secondaryText: Color(0xFF748097),
    mutedText: Color(0xFF748097),
    hintText: Color(0xFF9BA5B5), // DERIVED
    link: Color(0xFF2F8687), // DERIVED: teal variant
    border: Color(0xFFE2E8F1),
    error: Color(0xFFC44B62),
    errorText: Color(0xFFC44B62),
    valid: Color(0xFF27805E), // DERIVED
    background: Color(0xFFFFFFFF),
    canvas: Color(0xFFFFFFFF),
    disabledSurface: Color(0xFFEDF0F6),
    track: Color(0xFFEDF0F6),
    softBorder: Color(0xFFE7EDF5), // DERIVED
    icon: Color(0xFF2F8687), // DERIVED: teal variant
    disabled: Color(0xFFD2D2D2), // DERIVED
    success: Color(0xFF27805E), // DERIVED
    successSurface: Color(0xFFEAF6F0), // DERIVED
    warning: Color(0xFFFF9800), // DERIVED
    warningSurface: Color(0xFFFFF4E5), // DERIVED
    caution: Color(0xFFA66F00), // DERIVED
    selectedSurface: Color(0xFFF1F9F9), // DERIVED: teal tint
    selectedBorder: Color(0xFFB7DEDE), // DERIVED: teal tint
  ),
  buttonRadius: 14,
  fieldRadius: 14,
);
