import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_apps_widgetbook/brands/rewards_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/components/pigui_labeled_text_field.dart';

import 'helpers.dart';

void main() {
  testWidgets('shows the label and reports changes', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    String? changed;

    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLabeledTextField(
          label: 'Email',
          controller: controller,
          onChanged: (value) => changed = value,
        ),
      ),
    );

    expect(find.text('Email'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'a@b.co');
    expect(changed, 'a@b.co');
    expect(controller.text, 'a@b.co');
  });

  testWidgets('shows the error message below the field', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLabeledTextField(
          label: 'Email',
          controller: controller,
          errorText: 'Enter a valid email address.',
        ),
      ),
    );

    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });

  testWidgets('shows the helper text when there is no error', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLabeledTextField(
          label: 'Password',
          controller: controller,
          helperText: 'At least 8 characters.',
        ),
      ),
    );

    expect(find.text('At least 8 characters.'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsNothing);
  });

  testWidgets('renders the label trailing and trailing slots', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      themedHost(
        rewardsBrand,
        PiguiLabeledTextField(
          label: 'Password',
          controller: controller,
          obscure: true,
          labelTrailing: const Text('Required'),
          trailing: const Icon(Icons.visibility_outlined),
        ),
      ),
    );

    expect(find.text('Required'), findsOneWidget);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });
}
