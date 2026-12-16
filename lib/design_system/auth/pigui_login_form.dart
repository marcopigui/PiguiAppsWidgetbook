import 'package:flutter/material.dart';

import '../components/pigui_button.dart';
import '../components/pigui_labeled_text_field.dart';
import '../components/pigui_password_toggle.dart';
import '../layout/pigui_entry_metrics.dart';
import '../layout/pigui_entry_scaffold.dart';
import 'pigui_auth_actions.dart';
import 'pigui_auth_header.dart';
import 'pigui_auth_links.dart';

/// Texts of the login screen. The defaults are the English copy of Pigui
/// Rewards.
@immutable
class PiguiLoginLabels {
  const PiguiLoginLabels({
    this.title = 'Welcome back!',
    this.emailLabel = 'Email address',
    this.emailHint = 'email@example.com',
    this.passwordLabel = 'Password',
    this.passwordHint = 'Your password',
    this.showPassword = 'Show password',
    this.hidePassword = 'Hide password',
    this.forgotPassword = 'Forgot password?',
    this.login = 'Log in',
    this.loggingIn = 'Logging in...',
    this.noAccount = 'New to Pigui?',
    this.signUp = 'Create an account',
    this.back = 'Back',
  });

  final String title;
  final String emailLabel;
  final String emailHint;
  final String passwordLabel;
  final String passwordHint;
  final String showPassword;
  final String hidePassword;
  final String forgotPassword;
  final String login;
  final String loggingIn;
  final String noAccount;
  final String signUp;
  final String back;
}

/// The login screen: header, email and password fields, optional
/// "Forgot password?" link, optional legal row, and the footer buttons.
///
/// The form does not validate or call any service. It shows the values the
/// app gives it and reports user actions through callbacks. Optional parts
/// are hidden by passing null: [onBack], [onForgotPassword], [onSignUp] and
/// [legal].
class PiguiLoginForm extends StatefulWidget {
  const PiguiLoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.showPassword,
    required this.onTogglePassword,
    required this.onSubmit,
    this.labels = const PiguiLoginLabels(),
    this.illustration,
    this.emailErrorText,
    this.passwordErrorText,
    this.onEmailUnfocused,
    this.loading = false,
    this.canSubmit = true,
    this.blockedReason,
    this.onBack,
    this.onForgotPassword,
    this.onSignUp,
    this.legal,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  /// Whether the password is visible.
  final bool showPassword;
  final VoidCallback onTogglePassword;

  /// Called when the user submits. Not called when [canSubmit] is false or
  /// while [loading].
  final VoidCallback onSubmit;

  final PiguiLoginLabels labels;

  /// Image above the title. Provided by the app.
  final Widget? illustration;

  final String? emailErrorText;
  final String? passwordErrorText;

  /// Called when the email field loses focus. The app can validate there.
  final VoidCallback? onEmailUnfocused;

  /// True while the app is logging in. Disables the fields and shows the
  /// spinner on the button.
  final bool loading;

  /// Whether the form has enough input to submit.
  final bool canSubmit;

  /// Explains why the button is disabled. Read to screen readers.
  final String? blockedReason;

  /// Shows the Back button when set.
  final VoidCallback? onBack;

  /// Shows the "Forgot password?" link when set.
  final VoidCallback? onForgotPassword;

  /// Shows the "New to Pigui? Create an account" row when set.
  final VoidCallback? onSignUp;

  /// Legal row placed under the fields. Hidden when null.
  final Widget? legal;

  @override
  State<PiguiLoginForm> createState() => _PiguiLoginFormState();
}

class _PiguiLoginFormState extends State<PiguiLoginForm> {
  final _emailFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _emailFocus.addListener(_onEmailFocusChange);
  }

  @override
  void dispose() {
    _emailFocus.removeListener(_onEmailFocusChange);
    _emailFocus.dispose();
    super.dispose();
  }

  void _onEmailFocusChange() {
    if (!_emailFocus.hasFocus) widget.onEmailUnfocused?.call();
  }

  bool get _submitEnabled => widget.canSubmit && !widget.loading;

  @override
  Widget build(BuildContext context) {
    final labels = widget.labels;
    final metrics = PiguiEntryMetrics.of(context);

    final content = AutofillGroup(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PiguiAuthHeader(
            title: labels.title,
            illustration: widget.illustration,
          ),
          SizedBox(height: metrics.sectionGap),
          PiguiLabeledTextField(
            label: labels.emailLabel,
            hint: labels.emailHint,
            controller: widget.emailController,
            focusNode: _emailFocus,
            errorText: widget.emailErrorText,
            enabled: !widget.loading,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username, AutofillHints.email],
            onSubmitted: (_) => FocusScope.of(context).nextFocus(),
          ),
          SizedBox(height: metrics.fieldGap),
          PiguiLabeledTextField(
            label: labels.passwordLabel,
            hint: labels.passwordHint,
            controller: widget.passwordController,
            errorText: widget.passwordErrorText,
            enabled: !widget.loading,
            obscure: !widget.showPassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            onSubmitted: (_) {
              if (_submitEnabled) widget.onSubmit();
            },
            trailing: PiguiPasswordToggle(
              obscured: !widget.showPassword,
              onChanged: widget.onTogglePassword,
              showLabel: labels.showPassword,
              hideLabel: labels.hidePassword,
            ),
          ),
          const SizedBox(height: 4),
          if (widget.onForgotPassword != null)
            Align(
              alignment: Alignment.centerRight,
              child: PiguiTextLink(
                label: labels.forgotPassword,
                onPressed: widget.loading ? null : widget.onForgotPassword,
              ),
            ),
          if (widget.legal != null) ...[
            SizedBox(height: metrics.fieldGap),
            widget.legal!,
          ],
        ],
      ),
    );

    final footer = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiAuthActions(
          onBack: widget.loading ? null : widget.onBack,
          backLabel: labels.back,
          primary: PiguiButton(
            label: widget.loading ? labels.loggingIn : labels.login,
            loading: widget.loading,
            onPressed: _submitEnabled ? widget.onSubmit : null,
            disabledReason: widget.blockedReason,
          ),
        ),
        if (widget.onSignUp != null) ...[
          const SizedBox(height: 4),
          PiguiAuthAlternate(
            question: labels.noAccount,
            action: labels.signUp,
            onPressed: widget.loading ? null : widget.onSignUp,
          ),
        ],
      ],
    );

    return PiguiEntryScaffold(content: content, footer: footer);
  }
}
