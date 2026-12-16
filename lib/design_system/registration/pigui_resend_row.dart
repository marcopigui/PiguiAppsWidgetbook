import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';

/// Texts of the resend row. The defaults are the English copy of Pigui
/// Rewards.
@immutable
class PiguiResendLabels {
  const PiguiResendLabels({
    this.question = "Didn't get the code?",
    this.resend = 'Resend it',
    this.sending = 'Sending...',
    this.resendIn = 'Resend in {time}',
    this.lockedSemantics = 'Resend not available yet',
    this.sendingSemantics = 'Sending a new code',
  });

  final String question;
  final String resend;
  final String sending;

  /// Countdown text. "{time}" is replaced with the remaining time, as m:ss.
  final String resendIn;

  /// Read to screen readers while the countdown runs. The exact time is not
  /// read, because it changes every second.
  final String lockedSemantics;
  final String sendingSemantics;
}

/// "Didn't get the code? Resend it", with a countdown while the app blocks
/// resending. The countdown runs in the app; this widget formats and shows it.
class PiguiResendRow extends StatelessWidget {
  const PiguiResendRow({
    super.key,
    required this.secondsLeft,
    required this.onResend,
    this.sending = false,
    this.labels = const PiguiResendLabels(),
  });

  /// Seconds before the user can resend. Zero or less means resend is open.
  final int secondsLeft;
  final bool sending;

  /// Null disables resending.
  final VoidCallback? onResend;
  final PiguiResendLabels labels;

  bool get _locked => secondsLeft > 0;

  static String _format(int seconds) {
    final minutes = seconds ~/ 60;
    final rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final typography = theme.typography;

    final String text;
    if (sending) {
      text = labels.sending;
    } else if (_locked) {
      text = labels.resendIn.replaceAll('{time}', _format(secondsLeft));
    } else {
      text = labels.resend;
    }

    final active = onResend != null && !_locked && !sending;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          labels.question,
          style: typography.caption.copyWith(color: colors.mutedText),
        ),
        MergeSemantics(
          child: Semantics(
            button: true,
            enabled: active,
            label: active
                ? labels.resend
                : sending
                ? labels.sendingSemantics
                : labels.lockedSemantics,
            child: TextButton(
              onPressed: active ? onResend : null,
              style: TextButton.styleFrom(
                minimumSize: const Size(0, 40),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                foregroundColor: colors.link,
                disabledForegroundColor: colors.actionPressed,
              ),
              child: Text(
                text,
                style: typography.caption.copyWith(
                  color: active ? colors.link : colors.actionPressed,
                  fontWeight: active ? FontWeight.w500 : FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
