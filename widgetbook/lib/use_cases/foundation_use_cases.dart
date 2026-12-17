import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

/// Color swatches of the active brand.
List<WidgetbookUseCase> colorUseCases() => [
  WidgetbookUseCase(
    name: 'Brand colors',
    builder: (context) {
      final theme = PiguiTheme.of(context);
      final colors = theme.colors;
      return _Page(
        children: [
          _Swatch('Accent (brand color)', theme.brand.accent),
          _Swatch('Action', colors.action),
          _Swatch('Action pressed', colors.actionPressed),
          _Swatch('Ink', colors.ink),
          _Swatch('Label', colors.label),
          _Swatch('Secondary text', colors.secondaryText),
          _Swatch('Muted text', colors.mutedText),
          _Swatch('Hint text', colors.hintText),
          _Swatch('Link', colors.link),
          _Swatch('Border', colors.border),
          _Swatch('Error', colors.error),
          _Swatch('Error text', colors.errorText),
          _Swatch('Valid', colors.valid),
          _Swatch('Background', colors.background),
          _Swatch('Canvas', colors.canvas),
          _Swatch('Disabled surface', colors.disabledSurface),
          _Swatch('Track', colors.track),
          _Swatch('Soft border', colors.softBorder),
          _Swatch('Icon', colors.icon),
          _Swatch('Disabled icon', colors.disabled),
          _Swatch('Success', colors.success),
          _Swatch('Success surface', colors.successSurface),
          _Swatch('Warning', colors.warning),
          _Swatch('Warning surface', colors.warningSurface),
        ],
      );
    },
  ),
];

/// Text styles of the active brand.
List<WidgetbookUseCase> typographyUseCases() => [
  WidgetbookUseCase(
    name: 'Text styles',
    builder: (context) {
      final typography = PiguiTheme.of(context).typography;
      return _Page(
        children: [
          Text('Title, base 26 / 600', style: typography.title),
          Text('Subtitle, base 14 / 400', style: typography.subtitle),
          Text('Body, base 15 / 400', style: typography.body),
          Text('Input, base 16 / 400', style: typography.input),
          Text('Hint, base 16 / 400', style: typography.hint),
          Text('Label, base 13 / 500', style: typography.label),
          Text('Caption, base 13 / 400', style: typography.caption),
          Text('Error, base 15 / 500', style: typography.error),
          Text('Link, base 13 / 500', style: typography.link),
          Text('Button, base 15 / 500', style: typography.button),
        ],
      );
    },
  ),
];

class _Page extends StatelessWidget {
  const _Page({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        for (final child in children)
          Padding(padding: const EdgeInsets.only(bottom: 16), child: child),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.name, this.color);

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final hex =
        '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0x1F000000)),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(child: Text(name)),
        Text(hex),
      ],
    );
  }
}
