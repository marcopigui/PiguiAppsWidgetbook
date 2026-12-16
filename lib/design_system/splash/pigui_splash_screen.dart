import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/pigui_theme.dart';
import 'pigui_splash_logo.dart';

/// Splash screen: the brand logo with its label, entering with a short fade and
/// rise, as in Pigui Rewards.
///
/// The screen only draws. It calls [onFinished] once, when the logo has finished
/// its presentation or after a 4.5 s cap if the video never starts. The app
/// decides where to go next, and waits for its own startup work as well.
class PiguiSplashScreen extends StatefulWidget {
  const PiguiSplashScreen({
    super.key,
    required this.onFinished,
    required this.assets,
  });

  final VoidCallback onFinished;

  /// Logo videos and still image. Apps pass their own; Widgetbook uses the
  /// bundled Rewards preview.
  final PiguiSplashAssets assets;

  @override
  State<PiguiSplashScreen> createState() => _PiguiSplashScreenState();
}

class _PiguiSplashScreenState extends State<PiguiSplashScreen>
    with SingleTickerProviderStateMixin {
  /// Longest wait for the logo, even if its video never starts.
  static const _maxHold = Duration(milliseconds: 4500);

  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _rise;
  Timer? _cap;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    final curve = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _fade = curve;
    _rise = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(curve);
    _controller.forward();
    _cap = Timer(_maxHold, _finish);
  }

  void _finish() {
    if (_finished) return;
    _finished = true;
    _cap?.cancel();
    widget.onFinished();
  }

  @override
  void dispose() {
    _cap?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = PiguiTheme.of(context);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      backgroundColor: theme.colors.background,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: reduceMotion ? kAlwaysCompleteAnimation : _fade,
            child: SlideTransition(
              position: reduceMotion
                  ? const AlwaysStoppedAnimation(Offset.zero)
                  : _rise,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PiguiSplashLogo(
                    assets: widget.assets,
                    color: theme.brand.logoColor,
                    reduceMotion: reduceMotion,
                    onFinished: _finish,
                  ),
                  const SizedBox(height: 7),
                  Semantics(
                    header: true,
                    child: Text(
                      theme.brand.splashLabel,
                      textAlign: TextAlign.center,
                      style: theme.typography.title.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.5,
                        height: 1.3,
                        color: theme.colors.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
