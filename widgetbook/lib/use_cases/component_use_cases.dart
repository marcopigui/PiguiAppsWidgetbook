import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

/// Button playground: label, enabled and loading are knobs.
List<WidgetbookUseCase> buttonUseCases() => [
  WidgetbookUseCase(
    name: 'Playground',
    builder: (context) {
      final label = context.knobs.string(
        label: 'Label',
        initialValue: 'Continue',
      );
      final enabled = context.knobs.boolean(
        label: 'Enabled',
        initialValue: true,
      );
      final loading = context.knobs.boolean(
        label: 'Loading',
        initialValue: false,
      );
      return _Frame(
        child: PiguiButton(
          label: label,
          loading: loading,
          onPressed: enabled ? () {} : null,
          disabledReason: 'Complete the form first',
        ),
      );
    },
  ),
  for (final kind in PiguiButtonKind.values)
    WidgetbookUseCase(
      name: _kindName(kind),
      builder: (context) => _Frame(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PiguiButton(label: 'Enabled', kind: kind, onPressed: () {}),
            const SizedBox(height: 12),
            PiguiButton(label: 'Disabled', kind: kind, onPressed: null),
            const SizedBox(height: 12),
            PiguiButton(
              label: 'Loading',
              kind: kind,
              onPressed: () {},
              loading: true,
            ),
            const SizedBox(height: 12),
            PiguiButton(
              label: 'With icon',
              kind: kind,
              icon: Icons.arrow_forward,
              onPressed: () {},
            ),
          ],
        ),
      ),
    ),
];

/// Text field states. Focus is shown by tapping the field in the preview.
List<WidgetbookUseCase> textFieldUseCases() => [
  WidgetbookUseCase(
    name: 'Playground',
    builder: (context) {
      final label = context.knobs.string(label: 'Label', initialValue: 'Email');
      final hint = context.knobs.string(
        label: 'Hint',
        initialValue: 'name@example.com',
      );
      final helper = context.knobs.string(
        label: 'Helper text',
        initialValue: '',
      );
      final error = context.knobs.string(label: 'Error text', initialValue: '');
      final enabled = context.knobs.boolean(
        label: 'Enabled',
        initialValue: true,
      );
      return _Frame(
        child: _FieldHost(
          builder: (controller) => PiguiLabeledTextField(
            label: label,
            hint: hint,
            controller: controller,
            helperText: helper.isEmpty ? null : helper,
            errorText: error.isEmpty ? null : error,
            enabled: enabled,
          ),
        ),
      );
    },
  ),
  WidgetbookUseCase(
    name: 'States',
    builder: (context) => _Frame(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _FieldHost(
            builder: (c) => PiguiLabeledTextField(
              label: 'Default',
              hint: 'Type here',
              controller: c,
            ),
          ),
          const SizedBox(height: 24),
          _FieldHost(
            builder: (c) => PiguiLabeledTextField(
              label: 'With helper',
              hint: 'At least 8 characters',
              controller: c,
              helperText: 'Use letters and numbers.',
            ),
          ),
          const SizedBox(height: 24),
          _FieldHost(
            builder: (c) => PiguiLabeledTextField(
              label: 'Error',
              hint: 'name@example.com',
              controller: c,
              errorText: 'Enter a valid email address.',
            ),
          ),
          const SizedBox(height: 24),
          _FieldHost(
            builder: (c) => PiguiLabeledTextField(
              label: 'Valid',
              hint: 'Repeat password',
              controller: c,
              valid: true,
            ),
          ),
          const SizedBox(height: 24),
          _FieldHost(
            builder: (c) => PiguiLabeledTextField(
              label: 'Disabled',
              hint: 'Not editable',
              controller: c,
              enabled: false,
            ),
          ),
          const SizedBox(height: 24),
          _FieldHost(
            builder: (c) => PiguiLabeledTextField(
              label: 'Password',
              hint: 'Password',
              controller: c,
              obscure: true,
              labelTrailing: const Text('Required'),
              trailing: const Icon(Icons.visibility_outlined),
            ),
          ),
        ],
      ),
    ),
  ),
];

/// The same component rendered once per brand, each inside its own theme.
List<WidgetbookUseCase> brandComparisonUseCases() => [
  WidgetbookUseCase(
    name: 'Compare brands',
    builder: (context) => SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [for (final brand in piguiBrands) _BrandColumn(brand: brand)],
      ),
    ),
  ),
];

class _BrandColumn extends StatelessWidget {
  const _BrandColumn({required this.brand});

  final PiguiBrand brand;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      child: Theme(
        data: buildPiguiTheme(brand),
        child: Builder(
          builder: (context) {
            final theme = PiguiTheme.of(context);
            return Container(
              padding: const EdgeInsets.all(16),
              color: theme.colors.canvas,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(brand.displayName, style: theme.typography.title),
                  const SizedBox(height: 16),
                  _FieldHost(
                    builder: (c) => PiguiLabeledTextField(
                      label: 'Email',
                      hint: 'name@example.com',
                      controller: c,
                    ),
                  ),
                  const SizedBox(height: 16),
                  PiguiButton(label: 'Primary', onPressed: () {}),
                  const SizedBox(height: 12),
                  PiguiButton(
                    label: 'Secondary',
                    kind: PiguiButtonKind.secondary,
                    onPressed: () {},
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

String _kindName(PiguiButtonKind kind) => switch (kind) {
  PiguiButtonKind.primary => 'Primary',
  PiguiButtonKind.secondary => 'Secondary',
  PiguiButtonKind.ghost => 'Ghost',
  PiguiButtonKind.danger => 'Danger',
  PiguiButtonKind.dangerGhost => 'Danger ghost',
};

class _Frame extends StatelessWidget {
  const _Frame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: child,
        ),
      ),
    );
  }
}

/// Owns a [TextEditingController] so a field can be previewed in Widgetbook.
class _FieldHost extends StatefulWidget {
  const _FieldHost({required this.builder});

  final Widget Function(TextEditingController controller) builder;

  @override
  State<_FieldHost> createState() => _FieldHostState();
}

class _FieldHostState extends State<_FieldHost> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_controller);
}
