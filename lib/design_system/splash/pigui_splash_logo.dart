import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Source colors of the bundled Rewards logo: the flat background of each file.
/// Mobile uses the blue video, web the orange one.
const Color _mobileLogoSource = Color(0xFF4F65C9);
const Color _webLogoSource = Color(0xFFF37D00);

/// Videos and still image of the splash logo.
///
/// Each app passes the videos and still image of its own brand. They already
/// carry the brand color, so the app uses [tint] false (the default).
/// With [tint] true the assets are recolored to the brand's `logoColor`;
/// only the Widgetbook preview does this, to show one set of assets in every brand.
@immutable
class PiguiSplashAssets {
  const PiguiSplashAssets({
    required this.mobileVideo,
    required this.webVideo,
    required this.still,
    this.tint = false,
  });

  /// Asset path of the video used on Android and iOS.
  final String mobileVideo;

  /// Asset path of the video used on web.
  final String webVideo;

  /// Asset path of the still image, shown when the video cannot play or the
  /// system asks for reduced motion.
  final String still;

  /// Recolors the logo to the brand's `logoColor`. Only valid for the bundled
  /// Rewards videos, whose background colors are known.
  final bool tint;
}

/// Logo width in logical pixels, as approved for every brand.
const double piguiSplashLogoSize = 184;

/// Color matrix (20 values, as [ColorFilter.matrix]) that moves the logo
/// background from [source] to [target].
///
/// The logo is a flat background with a white pig, so each channel is mapped
/// by the same whiteness: white stays white and the background becomes
/// [target]. Pixels in between keep their soft edges.
@visibleForTesting
List<double> splashLogoMatrix({required Color source, required Color target}) {
  final sourceLuma = (source.r + source.g + source.b) / 3;
  const weight = 1 / 3;

  List<double> row(double targetChannel) {
    final gain = (1 - targetChannel) / (1 - sourceLuma);
    final offset = targetChannel - gain * sourceLuma;
    return [gain * weight, gain * weight, gain * weight, 0, offset * 255];
  }

  return [...row(target.r), ...row(target.g), ...row(target.b), 0, 0, 0, 1, 0];
}

ColorFilter _logoFilter({required Color source, required Color target}) =>
    ColorFilter.matrix(splashLogoMatrix(source: source, target: target));

/// The Pigui logo of the splash screen: the original video, recolored to the
/// brand color, or the still image when the video cannot play or the system
/// asks for reduced motion.
///
/// [onFinished] runs once, when the logo has finished its presentation: 350 ms
/// after the video ends, or 2.2 s after the still image appears.
class PiguiSplashLogo extends StatefulWidget {
  const PiguiSplashLogo({
    super.key,
    required this.assets,
    required this.color,
    required this.reduceMotion,
    required this.onFinished,
  });

  final PiguiSplashAssets assets;
  final Color color;
  final bool reduceMotion;
  final VoidCallback onFinished;

  @override
  State<PiguiSplashLogo> createState() => _PiguiSplashLogoState();
}

class _PiguiSplashLogoState extends State<PiguiSplashLogo> {
  static const _afterVideo = Duration(milliseconds: 350);
  static const _afterStill = Duration(milliseconds: 2200);

  VideoPlayerController? _video;
  bool _playing = false;
  bool _ended = false;
  Timer? _advance;

  @override
  void initState() {
    super.initState();
    if (widget.reduceMotion) {
      _showStill();
    } else {
      _play();
    }
  }

  Future<void> _play() async {
    final controller = VideoPlayerController.asset(
      kIsWeb ? widget.assets.webVideo : widget.assets.mobileVideo,
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    try {
      await controller.initialize();
      await controller.setVolume(0);
      if (!mounted) {
        await controller.dispose();
        return;
      }
      controller.addListener(_onTick);
      await controller.play();
    } catch (_) {
      await controller.dispose();
      if (mounted) _showStill();
      return;
    }
    if (!mounted) return;
    setState(() {
      _video = controller;
      _playing = true;
    });
  }

  void _onTick() {
    final value = _video?.value;
    if (value == null || _ended || !value.isInitialized) return;
    if (value.hasError) {
      _ended = true;
      _showStill();
      return;
    }
    final nearEnd =
        value.duration > Duration.zero &&
        value.position >= value.duration - const Duration(milliseconds: 80);
    final stopped = !value.isPlaying && value.position > Duration.zero;
    if (nearEnd || stopped) {
      _ended = true;
      _advance = Timer(_afterVideo, _finish);
    }
  }

  void _showStill() {
    if (_playing) setState(() => _playing = false);
    _advance?.cancel();
    _advance = Timer(_afterStill, _finish);
  }

  bool _finished = false;

  void _finish() {
    if (_finished) return;
    _finished = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _advance?.cancel();
    _video?.removeListener(_onTick);
    _video?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final video = _video;
    final Widget content = _playing && video != null
        ? FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: video.value.size.width,
              height: video.value.size.height,
              child: VideoPlayer(video),
            ),
          )
        : Image.asset(widget.assets.still, fit: BoxFit.contain);

    final Widget logo;
    if (!widget.assets.tint) {
      logo = content;
    } else if (kIsWeb && _playing && video != null) {
      // On web the video is an HTML element, which a color filter cannot
      // paint: the filter would hide it. The web preview video stays orange.
      logo = content;
    } else {
      final filter = _logoFilter(
        source: _playing && kIsWeb ? _webLogoSource : _mobileLogoSource,
        target: widget.color,
      );
      logo = ColorFiltered(colorFilter: filter, child: content);
    }

    return Semantics(
      image: true,
      label: 'Pigui logo',
      child: SizedBox(
        width: piguiSplashLogoSize,
        height: piguiSplashLogoSize,
        child: ExcludeSemantics(child: logo),
      ),
    );
  }
}
