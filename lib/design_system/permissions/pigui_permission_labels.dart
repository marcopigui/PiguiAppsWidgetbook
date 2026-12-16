import 'package:flutter/foundation.dart';

/// Texts of the permissions screen that are not specific to one permission.
///
/// The defaults are the English copy of Pigui Rewards. An app that needs
/// another language passes its own values.
@immutable
class PiguiPermissionLabels {
  const PiguiPermissionLabels({
    this.continueAction = 'Continue',
    this.applying = 'Applying...',
    this.allow = 'Allow',
    this.denied = 'Denied',
    this.granted = 'Allowed',
    this.blocked = 'Blocked',
    this.unavailable = 'Not available on this device',
    this.checking = 'Checking...',
    this.checkErrorTitle = 'Permission check failed',
    this.checkErrorMessage = 'Could not check permissions.',
    this.retry = 'Try again',
  });

  final String continueAction;
  final String applying;
  final String allow;
  final String denied;
  final String granted;
  final String blocked;
  final String unavailable;
  final String checking;
  final String checkErrorTitle;
  final String checkErrorMessage;
  final String retry;
}
