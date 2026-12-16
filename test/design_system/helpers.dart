import 'package:flutter/material.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_brand.dart';
import 'package:pigui_apps_widgetbook/design_system/theme/pigui_theme.dart';

/// Hosts a component under a brand theme, the way Widgetbook does.
Widget themedHost(PiguiBrand brand, Widget child) {
  return MaterialApp(
    theme: buildPiguiTheme(brand),
    home: Scaffold(
      body: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}
