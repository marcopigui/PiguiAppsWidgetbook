import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

/// Example copy and sample values. Lives only in Widgetbook.
Widget _illustration() =>
    Image.asset('assets/illustrations/pigui_login.png', fit: BoxFit.contain);

/// Sample legal links, as in Pigui Rewards' registration step two.
List<PiguiLegalLink> _legalLinks() => [
  PiguiLegalLink(label: 'General terms', onTap: () {}),
  PiguiLegalLink(label: 'Pigui rewards terms', onTap: () {}),
  PiguiLegalLink(label: 'Privacy & policy', onTap: () {}),
];

/// Which legal row, if any, the login shows.
enum _LegalMode { none, textOnly, checkbox }

/// Host for the login form. Owns the controllers and the sample state, so each
/// use case is a configuration of this widget.
class _LoginHost extends StatefulWidget {
  const _LoginHost({
    this.email = '',
    this.password = '',
    this.emailError,
    this.passwordError,
    this.loading = false,
    this.blockedReason,
    this.showBack = true,
    this.showForgot = true,
    this.showSignUp = true,
    this.legal = _LegalMode.none,
    this.legalError,
    this.interactive = false,
  });

  final String email;
  final String password;
  final String? emailError;
  final String? passwordError;
  final bool loading;
  final String? blockedReason;
  final bool showBack;
  final bool showForgot;
  final bool showSignUp;
  final _LegalMode legal;
  final String? legalError;

  /// When true, submit simulates a login: it shows the spinner and rejects any
  /// password other than "secret".
  final bool interactive;

  @override
  State<_LoginHost> createState() => _LoginHostState();
}

class _LoginHostState extends State<_LoginHost> {
  late final _email = TextEditingController(text: widget.email);
  late final _password = TextEditingController(text: widget.password);
  bool _showPassword = false;
  bool _loading = false;
  bool _accepted = false;
  String? _emailError;
  String? _passwordError;

  @override
  void initState() {
    super.initState();
    _emailError = widget.emailError;
    _passwordError = widget.passwordError;
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!widget.interactive) return;
    setState(() {
      _loading = true;
      _passwordError = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() {
      _loading = false;
      if (_password.text != 'secret') {
        _passwordError = 'Email or password incorrect';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final loading = widget.interactive ? _loading : widget.loading;
    final legal = switch (widget.legal) {
      _LegalMode.none => null,
      _LegalMode.textOnly => PiguiLegalConsent(
        links: _legalLinks(),
        prefix: 'By continuing you agree to the ',
      ),
      _LegalMode.checkbox => PiguiLegalConsent(
        links: _legalLinks(),
        accepted: _accepted,
        onAcceptedChanged: (value) => setState(() => _accepted = value),
        errorText: widget.legalError,
      ),
    };

    // The form is a full page: it scrolls by itself, so it must not be wrapped
    // in another scroll view (that gives it unbounded height).
    return PiguiLoginForm(
      illustration: _illustration(),
      emailController: _email,
      passwordController: _password,
      emailErrorText: _emailError,
      passwordErrorText: _passwordError,
      showPassword: _showPassword,
      onTogglePassword: () => setState(() => _showPassword = !_showPassword),
      loading: loading,
      canSubmit: widget.blockedReason == null,
      blockedReason: widget.blockedReason,
      onSubmit: _submit,
      onBack: widget.showBack ? () {} : null,
      onForgotPassword: widget.showForgot ? () {} : null,
      onSignUp: widget.showSignUp ? () {} : null,
      legal: legal,
    );
  }
}

/// Login states. Optional links and the legal row are shown or hidden by
/// passing or omitting them.
List<WidgetbookUseCase> loginUseCases() => [
  WidgetbookUseCase(name: 'Default', builder: (context) => const _LoginHost()),
  WidgetbookUseCase(
    name: 'Interactive',
    builder: (context) =>
        const _LoginHost(interactive: true, legal: _LegalMode.checkbox),
  ),
  WidgetbookUseCase(
    name: 'Filled',
    builder: (context) =>
        const _LoginHost(email: 'name@example.com', password: 'secret'),
  ),
  WidgetbookUseCase(
    name: 'Errors',
    builder: (context) => const _LoginHost(
      email: 'name@example',
      password: 'wrong',
      emailError: 'Invalid email address',
      passwordError: 'Email or password incorrect',
    ),
  ),
  WidgetbookUseCase(
    name: 'Loading',
    builder: (context) => const _LoginHost(
      email: 'name@example.com',
      password: 'secret',
      loading: true,
    ),
  ),
  WidgetbookUseCase(
    name: 'Disabled with reason',
    builder: (context) =>
        const _LoginHost(blockedReason: 'Enter your email and password'),
  ),
  WidgetbookUseCase(
    name: 'Without optional links',
    builder: (context) =>
        const _LoginHost(showBack: false, showForgot: false, showSignUp: false),
  ),
  WidgetbookUseCase(
    name: 'Legal text only',
    builder: (context) => const _LoginHost(legal: _LegalMode.textOnly),
  ),
  WidgetbookUseCase(
    name: 'Legal checkbox',
    builder: (context) => const _LoginHost(
      email: 'name@example.com',
      password: 'secret',
      legal: _LegalMode.checkbox,
    ),
  ),
  WidgetbookUseCase(
    name: 'Legal not accepted',
    builder: (context) => const _LoginHost(
      email: 'name@example.com',
      password: 'secret',
      legal: _LegalMode.checkbox,
      legalError: 'Accept the terms and conditions to continue.',
    ),
  ),
];

/// The legal row on its own: text with links, and with a checkbox.
List<WidgetbookUseCase> legalConsentUseCases() => [
  WidgetbookUseCase(
    name: 'Text only',
    builder: (context) => Padding(
      padding: const EdgeInsets.all(24),
      child: PiguiLegalConsent(links: _legalLinks()),
    ),
  ),
  WidgetbookUseCase(
    name: 'With checkbox',
    builder: (context) => const Padding(
      padding: EdgeInsets.all(24),
      child: _LegalCheckboxSample(),
    ),
  ),
];

class _LegalCheckboxSample extends StatefulWidget {
  const _LegalCheckboxSample();

  @override
  State<_LegalCheckboxSample> createState() => _LegalCheckboxSampleState();
}

class _LegalCheckboxSampleState extends State<_LegalCheckboxSample> {
  bool _accepted = false;

  @override
  Widget build(BuildContext context) {
    return PiguiLegalConsent(
      links: _legalLinks(),
      accepted: _accepted,
      onAcceptedChanged: (value) => setState(() => _accepted = value),
    );
  }
}
