import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';
import 'pigui_entry_metrics.dart';

/// Page of the entry flow: white background, a centered column of at most 380
/// logical pixels, and an optional footer (buttons).
///
/// Two layouts:
/// - default: the group is centered in the available height, with its natural
///   height, and scrolls when it does not fit. The footer sits one section gap
///   below the content. It is not pinned to the bottom.
/// - [expandContent]: the content fills the space above the footer, and the
///   footer is pinned with a 20 px margin. Used for loading and error views.
class PiguiEntryScaffold extends StatelessWidget {
  const PiguiEntryScaffold({
    super.key,
    required this.content,
    this.footer,
    this.expandContent = false,
  });

  final Widget content;
  final Widget? footer;
  final bool expandContent;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colors.canvas,
      body: SafeArea(
        child: expandContent
            ? Column(
                children: [
                  Expanded(child: content),
                  if (footer != null)
                    Padding(padding: const EdgeInsets.all(20), child: footer),
                ],
              )
            : _buildGroup(context),
      ),
    );
  }

  Widget _buildGroup(BuildContext context) {
    final metrics = PiguiEntryMetrics.of(context);

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.all(metrics.padding),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - metrics.padding * 2).clamp(
              0,
              double.infinity,
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: metrics.formWidth),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  content,
                  if (footer != null) ...[
                    SizedBox(height: metrics.sectionGap),
                    footer!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
