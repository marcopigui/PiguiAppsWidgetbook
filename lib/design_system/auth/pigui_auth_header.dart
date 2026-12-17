import 'package:flutter/material.dart';

import '../components/pigui_balanced_text.dart';
import '../layout/pigui_entry_metrics.dart';
import '../theme/pigui_theme.dart';

/// Top of an entry screen: an illustration above a title.
///
/// The illustration is a slot: the app passes its own image, so the design
/// system does not own the mascot. It is decorative and is hidden from screen
/// readers. The title is announced as a header.
class PiguiAuthHeader extends StatelessWidget {
  const PiguiAuthHeader({
    super.key,
    required this.title,
    this.illustration,
    this.titleLetterSpacing,
    this.titleCursor = false,
  });

  final String title;
  final Widget? illustration;

  /// Overrides the title's letter spacing. Null keeps the brand value.
  final double? titleLetterSpacing;

  /// Blinking cursor after the title, as in the name step of Rewards: it tells
  /// the user the greeting is waiting for their name.
  final bool titleCursor;

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final metrics = PiguiEntryMetrics.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (illustration != null) ...[
          ExcludeSemantics(
            child: Center(
              child: SizedBox(
                height: metrics.mascot,
                child: FittedBox(child: illustration),
              ),
            ),
          ),
          SizedBox(height: metrics.heroGap),
        ],
        Semantics(
          header: true,
          child: titleCursor
              ? Text.rich(
                  TextSpan(
                    style: theme.typography.title.copyWith(
                      fontSize: metrics.titleSize,
                      letterSpacing: titleLetterSpacing,
                    ),
                    children: [
                      TextSpan(text: title),
                      const WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: _TypingCursor(),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                )
              : PiguiBalancedText(
                  title,
                  style: theme.typography.title.copyWith(
                    fontSize: metrics.titleSize,
                    letterSpacing: titleLetterSpacing,
                  ),
                ),
        ),
      ],
    );
  }
}

/// Orange bar that blinks once per second, with the first half on. Stops when
/// the system asks for reduced motion.
class _TypingCursor extends StatefulWidget {
  const _TypingCursor();

  @override
  State<_TypingCursor> createState() => _TypingCursorState();
}

class _TypingCursorState extends State<_TypingCursor>
    with SingleTickerProviderStateMixin {
  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _blink.stop();
      _blink.value = 0;
    } else if (!_blink.isAnimating) {
      _blink.repeat();
    }
  }

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = PiguiTheme.of(context).colors.action;
    return AnimatedBuilder(
      animation: _blink,
      builder: (context, _) => Opacity(
        // Steps: on for the first half of the cycle, off for the second.
        opacity: _blink.value < 0.5 ? 1 : 0,
        child: Container(
          width: 2,
          height: PiguiTheme.of(context).metrics.scaledFontSize(26) * 0.85,
          margin: const EdgeInsets.only(left: 5),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}
