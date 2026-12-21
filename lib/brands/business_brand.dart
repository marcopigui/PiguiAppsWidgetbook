import 'package:flutter/material.dart';

import '../design_system/theme/pigui_brand.dart';

/// Pigui Business. Values from `lib/ui.dart` and `lib/auth_screens.dart` in
/// business-web-vacio.
///
/// Tones marked DERIVED are not in the source: they follow the same family and
/// must be checked on screen before the Business theme is approved.
const PiguiBrand businessBrand = PiguiBrand(
  id: 'business',
  displayName: 'Pigui Business',
  accent: Color(0xFF1C2B4C),
  logoColor: Color(0xFF1C2B4C), // DERIVED: validate on screen
  splashLabel: 'Business App',
  wordmarkColor: Color(0xFF1C2B4C),
  colors: PiguiColors(
    action: Color(0xFF1C2B4C),
    actionPressed: Color(0xFF13203A), // DERIVED
    ink: Color(0xFF1B2744),
    label: Color(0xFF52617A),
    secondaryText: Color(0xFF52617A),
    mutedText: Color(0xFF8390A7),
    hintText: Color(0xFF9BA5B5), // DERIVED
    link: Color(0xFF1C2B4C), // DERIVED
    border: Color(0xFFDCE3EE),
    error: Color(0xFFC44B62),
    errorText: Color(0xFFBA394C),
    valid: Color(0xFF27805E),
    background: Color(0xFFFFFFFF),
    canvas: Color(0xFFF3F6FC),
    disabledSurface: Color(0xFFEDF0F6), // DERIVED
    track: Color(0xFFEDF0F6), // DERIVED
    softBorder: Color(0xFFE7EDF5), // DERIVED
    icon: Color(0xFF1C2B4C),
    disabled: Color(0xFFD2D2D2), // DERIVED
    success: Color(0xFF27805E),
    successSurface: Color(0xFFEAF6F0),
    warning: Color(0xFFFF9800), // DERIVED
    warningSurface: Color(0xFFFFF4E5), // DERIVED
    caution: Color(0xFFA66F00), // DERIVED
    selectedSurface: Color(0xFFF1F4FA), // DERIVED
    selectedBorder: Color(0xFFC7D1E3), // DERIVED
  ),
  buttonRadius: 14,
  fieldRadius: 12,
);
