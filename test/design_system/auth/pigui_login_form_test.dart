import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/auth/pigui_login_form.dart';

import '../helpers.dart';

Widget _form({
  required VoidCallback onSubmit,
  bool canSubmit = true,
  bool loading = false,
  VoidCallback? onBack,
  VoidCallback? onForgotPassword,
  VoidCallback? onSignUp,
  VoidCallback? onTogglePassword,
  VoidCallback? onEmailUnfocused,
  Widget? legal,
  Widget? illustration,
  String? blockedReason,
}) {
  return _FormHost(
    onSubmit: onSubmit,
    canSubmit: canSubmit,
    loading: loading,
    onBack: onBack,
    onForgotPassword: onForgotPassword,
    onSignUp: onSignUp,
    onTogglePassword: onTogglePassword ?? () {},
    onEmailUnfocused: onEmailUnfocused,
    legal: legal,
    illustration: illustration,
    blockedReason: blockedReason,
  );
}

class _FormHost extends StatefulWidget {
  const _FormHost({
    required this.onSubmit,
    required this.canSubmit,
    required this.loading,
    required this.onTogglePassword,
    this.onBack,
    this.onForgotPassword,
    this.onSignUp,
    this.onEmailUnfocused,
    this.legal,
    this.illustration,
    this.blockedReason,
  });

  final VoidCallback onSubmit;
  final bool canSubmit;
  final bool loading;
  final VoidCallback onTogglePassword;
  final VoidCallback? onBack;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onSignUp;
  final VoidCallback? onEmailUnfocused;
  final Widget? legal;
  final Widget? illustration;
  final String? blockedReason;

  @override
  State<_FormHost> createState() => _FormHostState();
}

class _FormHostState extends State<_FormHost> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PiguiLoginForm(
      emailController: _email,
      passwordController: _password,
      showPassword: false,
      onTogglePassword: widget.onTogglePassword,
      onSubmit: widget.onSubmit,
      canSubmit: widget.canSubmit,
      loading: widget.loading,
      onBack: widget.onBack,
      onForgotPassword: widget.onForgotPassword,
      onSignUp: widget.onSignUp,
      onEmailUnfocused: widget.onEmailUnfocused,
      legal: widget.legal,
      illustration: widget.illustration,
      blockedReason: widget.blockedReason,
    );
  }
}

void main() {
  testWidgets('shows the title, both fields and the buttons', (tester) async {
    await tester.pumpWidget(themedHost(rewardsBrand, _form(onSubmit: () {})));

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot password?'), findsNothing);
    expect(find.text('Log in'), findsOneWidget);
  });

  testWidgets('submit calls onSubmit only when allowed and not loading', (
    tester,
  ) async {
    var submits = 0;
    await tester.pumpWidget(
      themedHost(rewardsBrand, _form(onSubmit: () => submits++)),
    );
    await tester.tap(find.text('Log in'));
    expect(submits, 1);

    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _form(onSubmit: () => submits++, canSubmit: false),
      ),
    );
    await tester.tap(find.text('Log in'));
    expect(submits, 1);

    await tester.pumpWidget(
      themedHost(rewardsBrand, _form(onSubmit: () => submits++, loading: true)),
    );
    expect(find.text('Logging in...'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(submits, 1);
  });

  testWidgets('Back is shown only when onBack is given', (tester) async {
    await tester.pumpWidget(themedHost(rewardsBrand, _form(onSubmit: () {})));
    expect(find.text('Back'), findsNothing);

    var backs = 0;
    await tester.pumpWidget(
      themedHost(rewardsBrand, _form(onSubmit: () {}, onBack: () => backs++)),
    );
    await tester.tap(find.text('Back'));
    expect(backs, 1);
  });

  testWidgets('Forgot password is shown only when its callback is given', (
    tester,
  ) async {
    await tester.pumpWidget(themedHost(rewardsBrand, _form(onSubmit: () {})));
    expect(find.text('Forgot password?'), findsNothing);

    var taps = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _form(onSubmit: () {}, onForgotPassword: () => taps++),
      ),
    );
    await tester.tap(find.text('Forgot password?'));
    expect(taps, 1);
  });

  testWidgets('the sign up row is shown only when its callback is given', (
    tester,
  ) async {
    await tester.pumpWidget(themedHost(rewardsBrand, _form(onSubmit: () {})));
    expect(find.text('Create an account'), findsNothing);

    var taps = 0;
    await tester.pumpWidget(
      themedHost(rewardsBrand, _form(onSubmit: () {}, onSignUp: () => taps++)),
    );
    expect(find.text('New to Pigui?'), findsOneWidget);
    await tester.tap(find.text('Create an account'));
    expect(taps, 1);
  });

  testWidgets('the legal row is shown only when it is given', (tester) async {
    await tester.pumpWidget(themedHost(rewardsBrand, _form(onSubmit: () {})));
    expect(find.text('Legal'), findsNothing);

    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _form(onSubmit: () {}, legal: const Text('Legal')),
      ),
    );
    expect(find.text('Legal'), findsOneWidget);
  });

  testWidgets('the illustration slot is rendered', (tester) async {
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _form(
          onSubmit: () {},
          illustration: const SizedBox(key: Key('login-art')),
        ),
      ),
    );
    expect(find.byKey(const Key('login-art')), findsOneWidget);
  });

  testWidgets('leaving the email field reports it', (tester) async {
    var unfocused = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _form(onSubmit: () {}, onEmailUnfocused: () => unfocused++),
      ),
    );

    await tester.tap(find.byType(TextField).first);
    await tester.pump();
    expect(unfocused, 0);

    await tester.tap(find.byType(TextField).last);
    await tester.pump();
    expect(unfocused, 1);
  });

  testWidgets('the password toggle calls onTogglePassword', (tester) async {
    var toggles = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        _form(onSubmit: () {}, onTogglePassword: () => toggles++),
      ),
    );

    await tester.tap(find.byTooltip('Show password'));
    expect(toggles, 1);
  });
}
