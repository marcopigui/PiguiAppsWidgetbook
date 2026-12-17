import 'package:flutter/material.dart';

import '../components/pigui_labeled_text_field.dart';
import '../components/pigui_password_toggle.dart';
import '../theme/pigui_theme.dart';

/// How strong a new password looks. The app computes it from its own rules and
/// passes the result in.
enum PiguiPasswordStrength { weak, medium, strong }

/// One password rule and whether the current value meets it.
@immutable
class PiguiPasswordRequirement {
  const PiguiPasswordRequirement({required this.label, required this.met});

  final String label;
  final bool met;
}

/// Password field for registration.
///
/// The strength shows as a label on the field's label line and tints the
/// border. [requirements] appear in a panel above the field while
/// [showRequirements] is true. The app decides when to show it, for example
/// only while the user is typing.
class PiguiPasswordField extends StatelessWidget {
  const PiguiPasswordField({
    super.key,
    required this.label,
    required this.controller,
    required this.showPassword,
    required this.onTogglePassword,
    required this.showLabel,
    required this.hideLabel,
    this.hint,
    this.errorText,
    this.enabled = true,
    this.focusNode,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.strength,
    this.strengthLabel,
    this.requirementsTitle,
    this.requirements = const [],
    this.showRequirements = false,
  });

  final String label;
  final TextEditingController controller;
  final bool showPassword;
  final VoidCallback onTogglePassword;
  final String showLabel;
  final String hideLabel;
  final String? hint;
  final String? errorText;
  final bool enabled;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Null while the field is empty: there is nothing to measure.
  final PiguiPasswordStrength? strength;

  /// Text for the strength, for example "Strong password".
  final String? strengthLabel;

  final String? requirementsTitle;
  final List<PiguiPasswordRequirement> requirements;
  final bool showRequirements;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final color = switch (strength) {
      null => null,
      PiguiPasswordStrength.weak => colors.error,
      PiguiPasswordStrength.medium => colors.caution,
      PiguiPasswordStrength.strong => colors.valid,
    };

    final field = PiguiLabeledTextField(
      label: label,
      hint: hint,
      controller: controller,
      errorText: errorText,
      enabled: enabled,
      focusNode: focusNode,
      obscure: !showPassword,
      accent: color,
      textInputAction: textInputAction,
      autofillHints: const [AutofillHints.newPassword],
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      labelTrailing: color != null && strengthLabel != null
          ? Semantics(
              liveRegion: true,
              child: Text(
                strengthLabel!,
                style: theme.typography.label.copyWith(color: color),
              ),
            )
          : null,
      trailing: PiguiPasswordToggle(
        obscured: !showPassword,
        onChanged: onTogglePassword,
        showLabel: showLabel,
        hideLabel: hideLabel,
      ),
    );

    if (!showRequirements || requirements.isEmpty) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _RequirementsPanel(title: requirementsTitle ?? '', items: requirements),
        SizedBox(height: theme.metrics.scale(8)),
        field,
      ],
    );
  }
}

/// Card with the password rules, two per row, each with a check box that turns
/// green when the rule is met.
class _RequirementsPanel extends StatelessWidget {
  const _RequirementsPanel({required this.title, required this.items});

  final String title;
  final List<PiguiPasswordRequirement> items;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;

    return Semantics(
      liveRegion: true,
      child: ExcludeSemantics(
        child: Container(
          padding: EdgeInsets.all(theme.metrics.scale(12)),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: BorderRadius.circular(theme.fieldRadius),
            border: Border.all(color: const Color(0xFFE4E8EF)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0F1B2744),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.typography.caption.copyWith(
                  fontWeight: FontWeight.w500,
                  color: colors.ink,
                ),
              ),
              SizedBox(height: theme.metrics.scale(9)),
              LayoutBuilder(
                builder: (context, constraints) {
                  final half =
                      (constraints.maxWidth - theme.metrics.scale(10)) / 2;
                  return Wrap(
                    spacing: theme.metrics.scale(10),
                    runSpacing: theme.metrics.scale(9),
                    children: [
                      for (final item in items)
                        SizedBox(
                          width: half,
                          child: _RequirementItem(
                            label: item.label,
                            met: item.met,
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RequirementItem extends StatelessWidget {
  const _RequirementItem({required this.label, required this.met});

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;

    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: theme.metrics.scale(16),
          height: theme.metrics.scale(16),
          decoration: BoxDecoration(
            color: met ? const Color(0xFFE8F5EE) : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: met ? const Color(0xFF78B799) : const Color(0xFFD3DCE5),
            ),
          ),
          child: met
              ? Icon(
                  Icons.check_rounded,
                  size: theme.metrics.scale(12),
                  color: colors.valid,
                )
              : null,
        ),
        SizedBox(width: theme.metrics.scale(6)),
        Expanded(
          child: Text(
            label,
            style: theme.typography.caption.copyWith(
              color: met ? colors.valid : colors.label,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}
