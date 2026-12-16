import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

/// Sample copy and rules, as in Pigui Rewards (English). Lives only in
/// Widgetbook. Each app supplies its own rules to the password field.
const _totalSteps = 5;

const _titles = [
  'Welcome',
  'Stay connected.',
  'Make it yours.',
  'Verify your account.',
  'Enter the code.',
];

const _rules = [
  '8+ characters',
  'Uppercase letter',
  'Lowercase letter',
  'Number',
  'Special character',
];

Widget _illustration(int step) => Image.asset(switch (step) {
  0 => 'assets/illustrations/pigui_signup_name.png',
  1 => 'assets/illustrations/pigui_signup_contact.png',
  2 => 'assets/illustrations/pigui_signup_password.png',
  3 => 'assets/illustrations/pigui_verify_method.png',
  _ => 'assets/illustrations/pigui_verify_email.png',
}, fit: BoxFit.contain);

/// Sample strength from the length of the password. The real app applies its
/// own rules.
PiguiPasswordStrength? _strength(String password) {
  if (password.isEmpty) return null;
  if (password.length >= 12) return PiguiPasswordStrength.strong;
  if (password.length >= 8) return PiguiPasswordStrength.medium;
  return PiguiPasswordStrength.weak;
}

List<PiguiPasswordRequirement> _requirements(String password) => [
  PiguiPasswordRequirement(label: _rules[0], met: password.length >= 8),
  PiguiPasswordRequirement(
    label: _rules[1],
    met: RegExp('[A-Z]').hasMatch(password),
  ),
  PiguiPasswordRequirement(
    label: _rules[2],
    met: RegExp('[a-z]').hasMatch(password),
  ),
  PiguiPasswordRequirement(
    label: _rules[3],
    met: RegExp('[0-9]').hasMatch(password),
  ),
  PiguiPasswordRequirement(
    label: _rules[4],
    met: RegExp(r'[^A-Za-z0-9]').hasMatch(password),
  ),
];

/// Host for the registration pages. It owns the controllers and the sample
/// state. In the flow use case it also moves between steps; the design system
/// itself never does.
class _RegistrationHost extends StatefulWidget {
  const _RegistrationHost({
    this.initialStep = 0,
    this.interactive = false,
    this.initialPassword = '',
    this.resendSeconds = 0,
  });

  final int initialStep;

  /// When true, Continue and Back move between steps.
  final bool interactive;
  final String initialPassword;
  final int resendSeconds;

  @override
  State<_RegistrationHost> createState() => _RegistrationHostState();
}

class _RegistrationHostState extends State<_RegistrationHost> {
  late int _step = widget.initialStep;
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _code = TextEditingController();
  final _codeFocus = FocusNode();
  bool _showPassword = false;
  final bool _sending = false;
  bool _loading = false;
  bool _sms = false;
  late final int _resendLeft = widget.resendSeconds;

  @override
  void initState() {
    super.initState();
    _password.text = widget.initialPassword;
  }

  @override
  void dispose() {
    for (final controller in [
      _first,
      _last,
      _email,
      _phone,
      _password,
      _confirm,
      _code,
    ]) {
      controller.dispose();
    }
    _codeFocus.dispose();
    super.dispose();
  }

  /// Rewards greeting on the name step: "Welcome" while the name is empty,
  /// then "Welcome, {name}!". The blinking cursor shows while it waits.
  String get _nameTitle {
    final name = _first.text.trim().replaceAll(RegExp(r'\s+'), ' ');
    return name.isEmpty ? 'Welcome' : 'Welcome, $name!';
  }

  void _next() {
    if (!widget.interactive) return;
    if (_step < _totalSteps - 1) {
      setState(() => _step++);
      return;
    }
    setState(() => _loading = true);
    Future<void>.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  void _back() {
    if (widget.interactive && _step > 0) setState(() => _step--);
  }

  Widget _content(int step) => switch (step) {
    0 => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiLabeledTextField(
          label: 'First name',
          hint: 'Your first name',
          controller: _first,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        PiguiLabeledTextField(
          label: 'Last name',
          hint: 'Your last name',
          controller: _last,
        ),
      ],
    ),
    1 => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiLabeledTextField(
          label: 'Email address',
          hint: 'email@example.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        PiguiPhoneField(
          label: 'Phone number',
          hint: '55 1234 5678',
          controller: _phone,
          countryFlag: '🇲🇽',
          countryCode: '52',
          countrySemanticsLabel: 'Country code: Mexico, +52',
          onPickCountry: () {},
        ),
      ],
    ),
    2 => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiPasswordField(
          label: 'Password',
          hint: 'At least 8 characters',
          controller: _password,
          showPassword: _showPassword,
          onTogglePassword: () =>
              setState(() => _showPassword = !_showPassword),
          showLabel: 'Show password',
          hideLabel: 'Hide password',
          strength: _strength(_password.text),
          strengthLabel: _strength(_password.text) == null
              ? null
              : 'Password strength',
          requirementsTitle: 'Password requirements',
          requirements: _requirements(_password.text),
          showRequirements: _password.text.isNotEmpty,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        PiguiLabeledTextField(
          label: 'Confirm password',
          hint: 'Repeat your password',
          controller: _confirm,
          obscure: true,
        ),
      ],
    ),
    3 => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiChoiceCard(
          icon: Icons.mail_outline,
          title: 'Email',
          destination: 'n***@example.com',
          selected: !_sms,
          onTap: () => setState(() => _sms = false),
        ),
        const SizedBox(height: 12),
        PiguiChoiceCard(
          icon: Icons.sms_outlined,
          title: 'Text message',
          destination: '+52 ** ** 5678',
          selected: _sms,
          onTap: () => setState(() => _sms = true),
        ),
      ],
    ),
    _ => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiCodeInput(
          controller: _code,
          focusNode: _codeFocus,
          length: 6,
          semanticsLabel: 'Verification code',
          autofocus: false,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        PiguiResendRow(
          secondsLeft: _resendLeft,
          sending: _sending,
          onResend: _resendLeft > 0 ? null : () {},
        ),
      ],
    ),
  };

  @override
  Widget build(BuildContext context) {
    return PiguiRegistrationPage(
      step: _step + 1,
      totalSteps: _totalSteps,
      progressLabel: 'Create account, step ${_step + 1} of $_totalSteps',
      title: _step == 0 ? _nameTitle : _titles[_step],
      titleCursor: _step == 0 && _first.text.trim().isEmpty,
      roomyHeader: _step == 0,
      illustration: _illustration(_step),
      content: _content(_step),
      primaryLabel: _step == _totalSteps - 1 ? 'Verify' : 'Continue',
      loading: _loading,
      onPrimary: _next,
      onBack: widget.interactive ? _back : () {},
      alternate: PiguiRegistrationAlternate(
        question: 'Already have an account?',
        action: 'Log in',
        onTap: () {},
      ),
    );
  }
}

/// One use case per step, plus the flow where the host moves between steps.
List<WidgetbookUseCase> registrationUseCases() => [
  WidgetbookUseCase(
    name: 'Step 1 name',
    builder: (context) => const _RegistrationHost(),
  ),
  WidgetbookUseCase(
    name: 'Step 2 contact',
    builder: (context) => const _RegistrationHost(initialStep: 1),
  ),
  WidgetbookUseCase(
    name: 'Step 3 password',
    builder: (context) =>
        const _RegistrationHost(initialStep: 2, initialPassword: 'Secret12'),
  ),
  WidgetbookUseCase(
    name: 'Step 4 verification method',
    builder: (context) => const _RegistrationHost(initialStep: 3),
  ),
  WidgetbookUseCase(
    name: 'Step 5 code',
    builder: (context) =>
        const _RegistrationHost(initialStep: 4, resendSeconds: 47),
  ),
  WidgetbookUseCase(
    name: 'Flow',
    builder: (context) => const _RegistrationHost(interactive: true),
  ),
];
