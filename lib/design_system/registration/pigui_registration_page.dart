import 'package:flutter/material.dart';

import '../auth/pigui_auth_actions.dart';
import '../auth/pigui_auth_header.dart';
import '../auth/pigui_auth_links.dart';
import '../components/pigui_button.dart';
import '../layout/pigui_entry_metrics.dart';
import '../layout/pigui_entry_scaffold.dart';
import 'pigui_step_progress.dart';

/// Link under the footer buttons, for example "Already have an account? Log
/// in".
@immutable
class PiguiRegistrationAlternate {
  const PiguiRegistrationAlternate({
    required this.question,
    required this.action,
    required this.onTap,
  });

  final String question;
  final String action;
  final VoidCallback onTap;
}

/// One page of the registration flow: illustration and title, progress bar,
/// the step's content and the footer buttons. The footer repeats on every step,
/// as in Rewards.
///
/// The page only draws. The app keeps the current step, decides how many steps
/// there are, validates the content and handles [onPrimary] and [onBack]. The
/// content of each step is any widget the app builds, so each app supplies its
/// own fields, validations and actions.
class PiguiRegistrationPage extends StatelessWidget {
  const PiguiRegistrationPage({
    super.key,
    required this.step,
    required this.totalSteps,
    required this.progressLabel,
    required this.title,
    required this.content,
    required this.primaryLabel,
    required this.onPrimary,
    this.illustration,
    this.onBack,
    this.backLabel = 'Back',
    this.alternate,
    this.titleCursor = false,
    this.roomyHeader = false,
    this.loading = false,
    this.disabledReason,
  });

  /// Completed steps, from 0 to [totalSteps].
  final int step;
  final int totalSteps;

  /// Read to screen readers, for example "Create account, step 2 of 5".
  final String progressLabel;

  final String title;
  final Widget? illustration;
  final Widget content;

  final String primaryLabel;

  /// Null disables the primary button.
  final VoidCallback? onPrimary;

  /// Shows the Back button when set.
  final VoidCallback? onBack;
  final String backLabel;

  /// Shows the link under the buttons when set.
  final PiguiRegistrationAlternate? alternate;

  /// Blinking cursor after the title. The app sets it while the greeting waits
  /// for the user's name.
  final bool titleCursor;

  /// Adds half a field gap between the title and the progress bar, as in the
  /// name step of Rewards.
  final bool roomyHeader;

  /// True while the app sends the step. Shows the spinner on the button, hides
  /// Back and disables the link.
  final bool loading;

  /// Explains why the primary button is disabled.
  final String? disabledReason;

  @override
  Widget build(BuildContext context) {
    final metrics = PiguiEntryMetrics.of(context);

    final body = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiAuthHeader(
          title: title,
          illustration: illustration,
          titleCursor: titleCursor,
        ),
        SizedBox(
          height: roomyHeader ? metrics.fieldGap * 1.5 : metrics.fieldGap,
        ),
        PiguiStepProgress(
          step: step,
          total: totalSteps,
          semanticsLabel: progressLabel,
        ),
        SizedBox(height: metrics.sectionGap * 1.5),
        content,
      ],
    );

    final alternateLink = alternate;
    final footer = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiAuthActions(
          onBack: loading ? null : onBack,
          backLabel: backLabel,
          primary: PiguiButton(
            label: primaryLabel,
            loading: loading,
            onPressed: loading ? null : onPrimary,
            disabledReason: disabledReason,
          ),
        ),
        if (alternateLink != null) ...[
          const SizedBox(height: 4),
          PiguiAuthAlternate(
            question: alternateLink.question,
            action: alternateLink.action,
            onPressed: loading ? null : alternateLink.onTap,
          ),
        ],
      ],
    );

    return PiguiEntryScaffold(content: body, footer: footer);
  }
}
