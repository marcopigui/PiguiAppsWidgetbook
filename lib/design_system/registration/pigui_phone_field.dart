import 'package:flutter/material.dart';

import '../components/pigui_labeled_text_field.dart';
import '../theme/pigui_theme.dart';

/// Phone number field with a country button at the start.
///
/// The button shows the flag and the dial code. The field does not list
/// countries: the app opens its own picker from [onPickCountry] and passes back
/// the chosen [countryFlag] and [countryCode].
class PiguiPhoneField extends StatelessWidget {
  const PiguiPhoneField({
    super.key,
    required this.label,
    required this.controller,
    required this.countryFlag,
    required this.countryCode,
    required this.countrySemanticsLabel,
    this.hint,
    this.errorText,
    this.enabled = true,
    this.focusNode,
    this.textInputAction,
    this.onPickCountry,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;

  /// Flag emoji of the selected country, for example "🇲🇽".
  final String countryFlag;

  /// Dial code without the plus sign, for example "52".
  final String countryCode;

  /// Read to screen readers for the country button, for example
  /// "Country code: Mexico, +52".
  final String countrySemanticsLabel;

  final String? hint;
  final String? errorText;
  final bool enabled;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;

  /// Opens the app's country picker. Null disables the button.
  final VoidCallback? onPickCountry;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return PiguiLabeledTextField(
      label: label,
      hint: hint,
      controller: controller,
      errorText: errorText,
      enabled: enabled,
      focusNode: focusNode,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      leading: _CountryButton(
        flag: countryFlag,
        code: countryCode,
        semanticsLabel: countrySemanticsLabel,
        onTap: enabled ? onPickCountry : null,
      ),
    );
  }
}

class _CountryButton extends StatelessWidget {
  const _CountryButton({
    required this.flag,
    required this.code,
    required this.semanticsLabel,
    required this.onTap,
  });

  final String flag;
  final String code;
  final String semanticsLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: theme.brand.controlHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(flag, style: TextStyle(fontSize: theme.metrics.scaledFontSize(18))),
                const SizedBox(width: 4),
                Text('+$code', style: theme.typography.input),
                Icon(
                  Icons.arrow_drop_down,
                  size: 20,
                  color: theme.colors.mutedText,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
