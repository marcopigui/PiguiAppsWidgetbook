import 'package:flutter/material.dart';

import '../design_system/theme/pigui_brand.dart';

/// Pigui Rewards. Values from `lib/ui/widgets/pigui_auth_layout.dart`
/// (`AuthTones`) in app-pigui-b2c, the entry flow the library extracts.
const PiguiBrand rewardsBrand = PiguiBrand(
  id: 'rewards',
  displayName: 'Pigui Rewards',
  accent: Color(0xFFF05A28),
  logoColor: Color(0xFFED6A1A),
  splashLabel: 'Rewards APP',
  wordmarkColor: Color(0xFFED6A1A),
  colors: PiguiColors(
    action: Color(0xFFED6A1A),
    actionPressed: Color(0xFFBF4C0B),
    ink: Color(0xFF1B2744),
    label: Color(0xFF52617A),
    secondaryText: Color(0xFF52617A),
    mutedText: Color(0xFF7F8CA3),
    hintText: Color(0xFF9BA5B5),
    link: Color(0xFFD65A10),
    border: Color(0xFFDFE5EE),
    error: Color(0xFFC84659),
    errorText: Color(0xFFBA394C),
    valid: Color(0xFF27805E),
    background: Color(0xFFFFFFFF),
    canvas: Color(0xFFFFFFFF),
    disabledSurface: Color(0xFFF5F5F5),
    track: Color(0xFFEDF0F6),
    softBorder: Color(0xFFE7EDF5),
    icon: Color(0xFF1C2B4C),
    disabled: Color(0xFFD2D2D2),
    success: Color(0xFF25825E),
    successSurface: Color(0xFFEAF6F0),
    warning: Color(0xFFFF9800),
    warningSurface: Color(0xFFFFF4E5),
    caution: Color(0xFFA66F00),
    selectedSurface: Color(0xFFFFF8F2),
    selectedBorder: Color(0xFFF0C6AB),
  ),
  buttonRadius: 14,
  fieldRadius: 12,
);
