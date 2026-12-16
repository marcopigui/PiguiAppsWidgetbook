import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart';

/// Example copy from Pigui Rewards (English). Lives only in Widgetbook; the
/// apps pass their own texts.
const _title = 'Good things are waiting for you.';

const _location = (
  icon: Icons.location_on_outlined,
  name: 'Location',
  description: 'Find stores near you.',
  allowHint: 'Allow location',
);

const _notifications = (
  icon: Icons.notifications_none_outlined,
  name: 'Notifications',
  description: 'Keep up with your rewards and orders.',
  allowHint: 'Allow notifications',
);

const _microphone = (
  icon: Icons.mic_none_outlined,
  name: 'Microphone',
  description: 'Talk to Pigui with your voice.',
  allowHint: 'Allow microphone',
);

PiguiPermissionItem _item(
  ({IconData icon, String name, String description, String allowHint}) data,
  PiguiPermissionState state,
) => PiguiPermissionItem(
  icon: data.icon,
  name: data.name,
  description: data.description,
  allowHint: data.allowHint,
  state: state,
);

Widget _illustration() => Image.asset(
  'assets/illustrations/pigui_permissions.png',
  fit: BoxFit.contain,
);

/// Permissions screen states. The screen is shown on the Widgetbook viewport.
List<WidgetbookUseCase> permissionUseCases() => [
  WidgetbookUseCase(
    name: 'Default',
    builder: (context) => PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      items: [
        _item(_location, PiguiPermissionState.allow),
        _item(_notifications, PiguiPermissionState.allow),
        _item(_microphone, PiguiPermissionState.allow),
      ],
      onRequest: (_) {},
      onContinue: () {},
    ),
  ),
  WidgetbookUseCase(
    name: 'Interactive',
    builder: (context) => const _InteractivePermissions(),
  ),
  WidgetbookUseCase(
    name: 'Mixed states',
    builder: (context) => PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      items: [
        _item(_location, PiguiPermissionState.granted),
        _item(_notifications, PiguiPermissionState.denied),
        _item(_microphone, PiguiPermissionState.blocked),
      ],
      onRequest: (_) {},
      onContinue: () {},
    ),
  ),
  WidgetbookUseCase(
    name: 'Unavailable',
    builder: (context) => PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      items: [
        _item(_location, PiguiPermissionState.granted),
        _item(_notifications, PiguiPermissionState.allow),
        _item(_microphone, PiguiPermissionState.unavailable),
      ],
      onRequest: (_) {},
      onContinue: () {},
    ),
  ),
  WidgetbookUseCase(
    name: 'Applying',
    builder: (context) => PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      applying: true,
      busy: true,
      items: [
        _item(_location, PiguiPermissionState.allow),
        _item(_notifications, PiguiPermissionState.allow),
        _item(_microphone, PiguiPermissionState.allow),
      ],
      onRequest: (_) {},
      onContinue: () {},
    ),
  ),
  WidgetbookUseCase(
    name: 'Checking',
    builder: (context) => PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      checking: true,
      items: const [],
      onRequest: (_) {},
      onContinue: () {},
    ),
  ),
  WidgetbookUseCase(
    name: 'Check error',
    builder: (context) => PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      checkError: true,
      onRetry: () {},
      items: const [],
      onRequest: (_) {},
      onContinue: () {},
    ),
  ),
];

/// Rows change state when tapped, so the tap feedback can be reviewed.
class _InteractivePermissions extends StatefulWidget {
  const _InteractivePermissions();

  @override
  State<_InteractivePermissions> createState() =>
      _InteractivePermissionsState();
}

class _InteractivePermissionsState extends State<_InteractivePermissions> {
  final Map<String, PiguiPermissionState> _states = {
    'location': PiguiPermissionState.allow,
    'notifications': PiguiPermissionState.allow,
    'microphone': PiguiPermissionState.allow,
  };

  PiguiPermissionItem _build(
    String key,
    ({IconData icon, String name, String description, String allowHint}) data,
  ) => _item(data, _states[key]!);

  @override
  Widget build(BuildContext context) {
    return PiguiPermissionsScreen(
      title: _title,
      illustration: _illustration(),
      items: [
        _build('location', _location),
        _build('notifications', _notifications),
        _build('microphone', _microphone),
      ],
      onRequest: (item) {
        final key = item.name.toLowerCase();
        setState(() => _states[key] = PiguiPermissionState.granted);
      },
      onContinue: () {},
    );
  }
}
