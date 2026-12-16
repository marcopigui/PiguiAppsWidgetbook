import 'package:flutter/material.dart';

/// What a permission row shows. The app decides the state; the design system
/// only draws it.
enum PiguiPermissionState {
  /// Not granted yet. The row can be tapped to ask.
  allow,

  /// Refused once. The row can still be tapped to ask again.
  denied,

  /// Granted.
  granted,

  /// Refused for good. The row is not tappable.
  blocked,

  /// The device does not support this permission. The row is not tappable.
  unavailable,
}

/// One row of the permissions list.
@immutable
class PiguiPermissionItem {
  const PiguiPermissionItem({
    required this.icon,
    required this.name,
    required this.description,
    required this.allowHint,
    required this.state,
  });

  final IconData icon;

  /// Visible title of the row, for example "Location".
  final String name;

  /// One line that says what the permission is for.
  final String description;

  /// Accessibility hint on tappable rows, for example "Allow location".
  /// Given whole, not built from [name], because word order changes by
  /// language.
  final String allowHint;

  final PiguiPermissionState state;

  /// Whether tapping the row asks for the permission.
  bool get isRequestable =>
      state == PiguiPermissionState.allow ||
      state == PiguiPermissionState.denied;
}
