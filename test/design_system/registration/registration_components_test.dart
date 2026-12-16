import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/components/pigui_button.dart';
import 'package:pigui_apps_widgetbook/design_system/registration/pigui_choice_card.dart';
import 'package:pigui_apps_widgetbook/design_system/registration/pigui_code_input.dart';
import 'package:pigui_apps_widgetbook/design_system/registration/pigui_password_field.dart';
import 'package:pigui_apps_widgetbook/design_system/registration/pigui_phone_field.dart';
import 'package:pigui_apps_widgetbook/design_system/registration/pigui_registration_page.dart';
import 'package:pigui_apps_widgetbook/design_system/registration/pigui_resend_row.dart';

import '../helpers.dart';

void main() {
  group('password field', () {
    testWidgets('shows the strength label when a strength is given', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiPasswordField(
            label: 'Password',
            controller: controller,
            showPassword: false,
            onTogglePassword: () {},
            showLabel: 'Show password',
            hideLabel: 'Hide password',
            strength: PiguiPasswordStrength.strong,
            strengthLabel: 'Strong password',
          ),
        ),
      );

      expect(find.text('Strong password'), findsOneWidget);
    });

    testWidgets('shows the requirements only while asked to', (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      const rules = [
        PiguiPasswordRequirement(label: '8+ characters', met: true),
        PiguiPasswordRequirement(label: 'Number', met: false),
      ];

      Widget field({required bool show}) => themedHost(
        rewardsBrand,
        PiguiPasswordField(
          label: 'Password',
          controller: controller,
          showPassword: false,
          onTogglePassword: () {},
          showLabel: 'Show password',
          hideLabel: 'Hide password',
          requirementsTitle: 'Password requirements',
          requirements: rules,
          showRequirements: show,
        ),
      );

      await tester.pumpWidget(field(show: false));
      expect(find.text('Password requirements'), findsNothing);

      await tester.pumpWidget(field(show: true));
      expect(find.text('Password requirements'), findsOneWidget);
      expect(find.text('8+ characters'), findsOneWidget);
      expect(find.text('Number'), findsOneWidget);
    });
  });

  testWidgets('the country button reports the tap and shows the dial code', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    var picks = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiPhoneField(
          label: 'Phone number',
          controller: controller,
          countryFlag: '🇲🇽',
          countryCode: '52',
          countrySemanticsLabel: 'Country code: Mexico, +52',
          onPickCountry: () => picks++,
        ),
      ),
    );

    expect(find.text('+52'), findsOneWidget);
    await tester.tap(find.text('+52'));
    expect(picks, 1);
  });

  testWidgets('a choice card reports the tap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiChoiceCard(
          icon: Icons.mail_outline,
          title: 'Email',
          destination: 'n***@example.com',
          selected: false,
          onTap: () => taps++,
        ),
      ),
    );

    await tester.tap(find.text('Email'));
    expect(taps, 1);
    expect(find.text('n***@example.com'), findsOneWidget);
  });

  testWidgets('the code input shows each typed digit in its box', (
    tester,
  ) async {
    final controller = TextEditingController();
    final focus = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focus.dispose);
    String? changed;
    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiCodeInput(
          controller: controller,
          focusNode: focus,
          length: 6,
          semanticsLabel: 'Verification code',
          autofocus: false,
          onChanged: (value) => changed = value,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '123');
    await tester.pump();
    expect(changed, '123');
    expect(find.text('1'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  group('resend row', () {
    testWidgets('shows the countdown and blocks the tap while it runs', (
      tester,
    ) async {
      var resends = 0;
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiResendRow(secondsLeft: 47, onResend: () => resends++),
        ),
      );

      expect(find.text('Resend in 0:47'), findsOneWidget);
      await tester.tap(find.text('Resend in 0:47'));
      expect(resends, 0);
    });

    testWidgets('allows resending when the countdown is over', (tester) async {
      var resends = 0;
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiResendRow(secondsLeft: 0, onResend: () => resends++),
        ),
      );

      expect(find.text('Resend it'), findsOneWidget);
      await tester.tap(find.text('Resend it'));
      expect(resends, 1);
    });
  });

  group('registration page', () {
    testWidgets('Back is shown only when onBack is given', (tester) async {
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiRegistrationPage(
            step: 2,
            totalSteps: 5,
            progressLabel: 'Create account, step 2 of 5',
            title: 'Stay connected.',
            content: const SizedBox(),
            primaryLabel: 'Continue',
            onPrimary: () {},
          ),
        ),
      );
      expect(find.text('Back'), findsNothing);

      var backs = 0;
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiRegistrationPage(
            step: 2,
            totalSteps: 5,
            progressLabel: 'Create account, step 2 of 5',
            title: 'Stay connected.',
            content: const SizedBox(),
            primaryLabel: 'Continue',
            onPrimary: () {},
            onBack: () => backs++,
          ),
        ),
      );
      await tester.tap(find.text('Back'));
      expect(backs, 1);
    });

    testWidgets('the progress label is announced and the primary acts', (
      tester,
    ) async {
      var primaries = 0;
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiRegistrationPage(
            step: 1,
            totalSteps: 5,
            progressLabel: 'Create account, step 1 of 5',
            title: 'Welcome',
            content: const Text('Step content'),
            primaryLabel: 'Continue',
            onPrimary: () => primaries++,
          ),
        ),
      );

      expect(find.text('Step content'), findsOneWidget);
      expect(
        find.bySemanticsLabel('Create account, step 1 of 5'),
        findsOneWidget,
      );
      await tester.tap(find.text('Continue'));
      expect(primaries, 1);
    });

    testWidgets('the footer link is shown and reports the tap', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiRegistrationPage(
            step: 0,
            totalSteps: 5,
            progressLabel: 'Create account, step 1 of 5',
            title: 'Welcome',
            content: const SizedBox(),
            primaryLabel: 'Continue',
            onPrimary: () {},
            onBack: () {},
            alternate: PiguiRegistrationAlternate(
              question: 'Already have an account?',
              action: 'Log in',
              onTap: () => taps++,
            ),
          ),
        ),
      );

      expect(find.text('Already have an account?'), findsOneWidget);
      await tester.tap(find.text('Log in'));
      expect(taps, 1);
    });

    testWidgets('loading shows the spinner and hides Back', (tester) async {
      await tester.pumpWidget(
        themedHost(
          rewardsBrand,
          PiguiRegistrationPage(
            step: 5,
            totalSteps: 5,
            progressLabel: 'Create account, step 5 of 5',
            title: 'Enter the code.',
            content: const SizedBox(),
            primaryLabel: 'Verify',
            onPrimary: () {},
            onBack: () {},
            loading: true,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Back'), findsNothing);
      final button = tester.widget<PiguiButton>(find.byType(PiguiButton));
      expect(button.onPressed, isNull);
    });
  });
}
