import 'package:flutter/material.dart';

import 'pigui_brand.dart';

/// Text styles of the entry flow, taken from Rewards (`AuthText`).
///
/// Sizes are logical pixels as Rewards renders them on web. Colors come from
/// the brand, so the same style changes with the theme.
@immutable
class PiguiTypography {
  PiguiTypography({required PiguiColors colors, required String fontFamily})
    : title = TextStyle(
        fontFamily: fontFamily,
        fontSize: 26,
        height: 1.24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.9,
        color: colors.ink,
      ),
      subtitle = TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 1.6,
        fontWeight: FontWeight.w400,
        color: colors.mutedText,
      ),
      body = TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w400,
        color: colors.ink,
      ),
      input = TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 1.4,
        fontWeight: FontWeight.w400,
        color: colors.ink,
      ),
      hint = TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 1.4,
        fontWeight: FontWeight.w400,
        color: colors.hintText,
      ),
      label = TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w500,
        color: colors.label,
      ),
      caption = TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w400,
        color: colors.mutedText,
      ),
      error = TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w500,
        color: colors.errorText,
      ),
      link = TextStyle(
        fontFamily: fontFamily,
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w500,
        color: colors.link,
      ),
      button = TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        height: 1.2,
        fontWeight: FontWeight.w500,
      );

  final TextStyle title;
  final TextStyle subtitle;
  final TextStyle body;
  final TextStyle input;
  final TextStyle hint;
  final TextStyle label;
  final TextStyle caption;
  final TextStyle error;
  final TextStyle link;

  /// Button text. Its color is set by the button, not the brand.
  final TextStyle button;
}
