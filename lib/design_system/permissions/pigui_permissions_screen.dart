import 'package:flutter/material.dart';

import '../auth/pigui_auth_header.dart';
import '../components/pigui_button.dart';
import '../layout/pigui_entry_metrics.dart';
import '../layout/pigui_entry_scaffold.dart';
import '../theme/pigui_brand.dart';
import '../theme/pigui_theme.dart';
import 'pigui_permission_item.dart';
import 'pigui_permission_labels.dart';

/// Permissions screen: an illustration, a title, one row per permission and
/// the continue button.
///
/// The screen only draws. It does not ask the operating system for anything,
/// does not count refusals and does not decide what a state means. The app
/// passes each row's [PiguiPermissionState] and handles [onRequest] and
/// [onContinue].
///
/// Layout follows the Pigui Rewards entry flow: the group is centered in the
/// available height, the continue button sits right below the rows, and the
/// title scales down on short screens. The screen has no animations, as in
/// Rewards.
class PiguiPermissionsScreen extends StatelessWidget {
  const PiguiPermissionsScreen({
    super.key,
    required this.title,
    required this.items,
    required this.onRequest,
    required this.onContinue,
    this.illustration,
    this.labels = const PiguiPermissionLabels(),
    this.applying = false,
    this.busy = false,
    this.checking = false,
    this.checkError = false,
    this.onRetry,
  });

  final String title;
  final List<PiguiPermissionItem> items;

  /// Called when a requestable row is tapped.
  final ValueChanged<PiguiPermissionItem> onRequest;

  /// Called when the continue button is tapped.
  final VoidCallback onContinue;

  /// Image shown above the title. The app provides it; the design system
  /// does not ship a mascot.
  final Widget? illustration;

  final PiguiPermissionLabels labels;

  /// True while the app is requesting every permission. Shows the spinner on
  /// the continue button.
  final bool applying;

  /// True while a system dialog is open. Disables all rows and the button.
  final bool busy;

  /// True while the app checks the current state. Shows a loading view.
  final bool checking;

  /// True when the check failed. Shows the error view with [onRetry].
  final bool checkError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);

    final continueButton = PiguiButton(
      label: applying ? labels.applying : labels.continueAction,
      loading: applying,
      onPressed: applying || checking || busy ? null : onContinue,
      disabledReason: checking ? labels.checking : null,
    );

    final showingStatus = checking || checkError;
    return PiguiEntryScaffold(
      expandContent: showingStatus,
      footer: continueButton,
      content: showingStatus ? _buildStatus(theme) : _buildRows(context),
    );
  }

  Widget _buildStatus(PiguiTheme theme) {
    final typography = theme.typography;

    if (checkError) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(theme.metrics.scale(24)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                labels.checkErrorTitle,
                textAlign: TextAlign.center,
                style: typography.title.copyWith(fontSize: 22),
              ),
              SizedBox(height: theme.metrics.scale(8)),
              Text(
                labels.checkErrorMessage,
                textAlign: TextAlign.center,
                style: typography.subtitle,
              ),
              SizedBox(height: theme.metrics.scale(24)),
              if (onRetry != null)
                PiguiButton(
                  label: labels.retry,
                  kind: PiguiButtonKind.secondary,
                  onPressed: onRetry,
                  expand: false,
                ),
            ],
          ),
        ),
      );
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: theme.metrics.scale(28),
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: theme.colors.action,
            ),
          ),
          SizedBox(height: theme.metrics.scale(12)),
          Text(labels.checking, style: typography.subtitle),
        ],
      ),
    );
  }

  /// Illustration, title, rows. The continue button is the footer, added by
  /// [PiguiEntryScaffold].
  Widget _buildRows(BuildContext context) {
    final metrics = PiguiEntryMetrics.of(context);
    final short = MediaQuery.sizeOf(context).height <= 600;
    final s = PiguiTheme.of(context).metrics;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PiguiAuthHeader(
          title: title,
          illustration: illustration,
          titleLetterSpacing: -1,
        ),
        SizedBox(height: metrics.sectionGap),
        for (final (index, item) in items.indexed) ...[
          if (index > 0) SizedBox(height: short ? s.scale(8) : s.scale(10)),
          _PermissionTile(
            item: item,
            labels: labels,
            rowPadding: short ? s.scale(8) : s.scale(15),
            onTap: busy || !item.isRequestable ? null : () => onRequest(item),
          ),
        ],
      ],
    );
  }
}

/// One permission card: icon, name, description and status. The whole card
/// is the tap target, as in Rewards.
class _PermissionTile extends StatelessWidget {
  const _PermissionTile({
    required this.item,
    required this.labels,
    required this.rowPadding,
    required this.onTap,
  });

  final PiguiPermissionItem item;
  final PiguiPermissionLabels labels;
  final double rowPadding;
  final VoidCallback? onTap;

  bool get _actionable => onTap != null && item.isRequestable;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final colors = theme.colors;
    final typography = theme.typography;
    final radius = BorderRadius.circular(theme.metrics.scale(16));
    final status = _statusOf(colors);

    final content = Container(
      constraints: BoxConstraints(minHeight: theme.metrics.scale(69)),
      padding: EdgeInsets.symmetric(
        horizontal: theme.metrics.scale(12),
        vertical: rowPadding,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: colors.softBorder),
        borderRadius: radius,
      ),
      child: Row(
        children: [
          Container(
            width: theme.metrics.scale(34),
            height: theme.metrics.scale(34),
            decoration: BoxDecoration(
              color: colors.track,
              borderRadius: BorderRadius.circular(theme.metrics.scale(10)),
            ),
            child: Icon(
              item.icon,
              size: theme.metrics.scale(18),
              color: item.state == PiguiPermissionState.unavailable
                  ? colors.disabled
                  : colors.icon,
            ),
          ),
          SizedBox(width: theme.metrics.scale(11)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: typography.body.copyWith(
                    fontSize: theme.metrics.scaledFontSize(15),
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                SizedBox(height: theme.metrics.scale(3)),
                Text(
                  item.description,
                  style: typography.caption.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
          SizedBox(width: theme.metrics.scale(8)),
          _StatusChip(status: status),
        ],
      ),
    );

    // The whole row is one accessible node. The tap action is declared here
    // because excluding the InkWell would also drop its gesture.
    return Semantics(
      button: _actionable,
      label: '${item.name}. ${item.description}',
      value: item.state == PiguiPermissionState.allow ? null : status.text,
      hint: _actionable ? item.allowHint : null,
      onTap: _actionable ? onTap : null,
      excludeSemantics: true,
      child: _actionable
          ? Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: radius,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: kPiguiTouchMin),
                  child: content,
                ),
              ),
            )
          : content,
    );
  }

  /// Status text, colors and icon for the current state. The icon is shown
  /// alongside color so the state is not carried by color alone.
  _Status _statusOf(PiguiColors colors) => switch (item.state) {
    PiguiPermissionState.allow => _Status(
      text: labels.allow,
      color: colors.action,
      background: colors.track,
    ),
    PiguiPermissionState.denied => _Status(
      text: labels.denied,
      color: colors.warning,
      background: colors.warningSurface,
    ),
    PiguiPermissionState.granted => _Status(
      text: labels.granted,
      color: colors.success,
      background: colors.successSurface,
      icon: Icons.check_rounded,
    ),
    PiguiPermissionState.blocked => _Status(
      text: labels.blocked,
      color: colors.mutedText,
      background: colors.disabledSurface,
      icon: Icons.block,
    ),
    PiguiPermissionState.unavailable => _Status(
      text: labels.unavailable,
      color: colors.mutedText,
      background: colors.disabledSurface,
    ),
  };
}

class _Status {
  const _Status({
    required this.text,
    required this.color,
    required this.background,
    this.icon,
  });

  final String text;
  final Color color;
  final Color background;
  final IconData? icon;
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final _Status status;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final typography = theme.typography;
    final s = theme.metrics;
    return Container(
      constraints: BoxConstraints(
        minWidth: s.scale(72),
        maxWidth: s.scale(112),
        minHeight: s.scale(36),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: s.scale(10),
        vertical: s.scale(8),
      ),
      decoration: BoxDecoration(
        color: status.background,
        borderRadius: BorderRadius.circular(s.scale(9)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (status.icon != null) ...[
            Icon(status.icon, size: s.scale(14), color: status.color),
            SizedBox(width: s.scale(4)),
          ],
          Flexible(
            child: Text(
              status.text,
              textAlign: TextAlign.center,
              style: typography.caption.copyWith(
                fontWeight: FontWeight.w500,
                color: status.color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
