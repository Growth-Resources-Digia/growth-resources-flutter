import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import 'story.dart';

/// Opens [story] full screen, starting at [initialIndex].
Future<void> openStoryViewer(
  BuildContext context,
  Story story, {
  int initialIndex = 0,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.black,
      transitionDuration: const Duration(milliseconds: 220),
      reverseTransitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (_, __, ___) =>
          StoryViewer(story: story, initialIndex: initialIndex),
      transitionsBuilder: (_, animation, __, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween(begin: 0.96, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    ),
  );
}

/// Full-screen story player: progress bars, tap to move, hold to pause,
/// swipe down to close, video slides, and a button on the last slide.
class StoryViewer extends StatefulWidget {
  const StoryViewer({super.key, required this.story, this.initialIndex = 0});

  final Story story;
  final int initialIndex;

  @override
  State<StoryViewer> createState() => _StoryViewerState();
}

class _StoryViewerState extends State<StoryViewer>
    with TickerProviderStateMixin {
  late int _index = widget.initialIndex.clamp(
    0,
    widget.story.slides.length - 1,
  );
  late final AnimationController _progress = AnimationController(vsync: this)
    ..addStatusListener(_onProgressStatus);
  late final AnimationController _settle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );

  /// Player for the current slide, when it is a video.
  VideoPlayerController? _video;

  double _dragOffset = 0;
  bool _closing = false;

  /// True while the reader holds the screen or drags it down.
  bool _held = false;

  List<StorySlide> get _slides => widget.story.slides;
  bool get _isLast => _index == _slides.length - 1;

  @override
  void initState() {
    super.initState();
    _startSlide();
  }

  @override
  void dispose() {
    _video?.dispose();
    _progress.dispose();
    _settle.dispose();
    super.dispose();
  }

  void _startSlide() {
    _progress
      ..stop()
      ..value = 0;
    _video?.dispose();
    _video = null;

    final slide = _slides[_index];
    final video = slide.video;
    if (video == null) {
      _runProgress(slide.duration);
    } else {
      _loadVideo(VideoPlayerController.asset(video), slide);
    }
  }

  /// Plays a video slide. The progress bar runs for the video's length and
  /// stays at zero until the first frame is ready.
  Future<void> _loadVideo(VideoPlayerController video, StorySlide slide) async {
    setState(() => _video = video);
    try {
      await video.initialize();
    } catch (error) {
      debugPrint('Story video failed to load: $error');
      if (identical(_video, video)) _runProgress(slide.duration);
      return;
    }
    // The reader moved on, or the viewer closed, while it loaded.
    if (!mounted || !identical(_video, video)) return;
    final length = video.value.duration;
    setState(() {});
    _runProgress(length > Duration.zero ? length : slide.duration);
  }

  void _runProgress(Duration duration) {
    _progress.duration = duration;
    if (_held || _closing) return;
    _progress.forward(from: _progress.value);
    _video?.play();
  }

  void _onProgressStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) _next();
  }

  void _next() {
    if (_isLast) {
      _close();
      return;
    }
    setState(() => _index++);
    _startSlide();
  }

  void _previous() {
    if (_index == 0) {
      _startSlide();
      return;
    }
    setState(() => _index--);
    _startSlide();
  }

  void _pause() {
    _held = true;
    _progress.stop();
    _video?.pause();
  }

  void _resume() {
    _held = false;
    if (_closing || _progress.isAnimating) return;
    final video = _video;
    // A video still loading starts itself once it is ready.
    if (video != null && !video.value.isInitialized) return;
    _progress.forward();
    video?.play();
  }

  void _close() {
    if (_closing) return;
    _closing = true;
    _progress.stop();
    _video?.pause();
    Navigator.of(context).pop();
  }

  void _onTapUp(TapUpDetails details) {
    final width = MediaQuery.sizeOf(context).width;
    if (details.globalPosition.dx < width * 0.3) {
      _previous();
    } else {
      _next();
    }
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _pause();
    setState(() => _dragOffset = math.max(0, _dragOffset + details.delta.dy));
  }

  void _onDragEnd(DragEndDetails details) {
    final fast = (details.primaryVelocity ?? 0) > 700;
    if (_dragOffset > 140 || fast) {
      _close();
      return;
    }
    final start = _dragOffset;
    final animation = Tween(
      begin: start,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _settle, curve: Curves.easeOutCubic));
    void listener() => setState(() => _dragOffset = animation.value);
    animation.addListener(listener);
    _settle.forward(from: 0).whenComplete(() {
      animation.removeListener(listener);
      _resume();
    });
  }

  /// Copies the coupon and keeps the story open, like Digia's built-in
  /// "Copy to clipboard" action.
  Future<void> _onCta() async {
    await Clipboard.setData(ClipboardData(text: widget.story.cta.couponCode));
    await HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final dragProgress = (_dragOffset / height).clamp(0.0, 1.0);
    final slide = _slides[_index];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Material(
        color: Colors.black.withValues(alpha: 1 - dragProgress),
        child: Transform.translate(
          offset: Offset(0, _dragOffset),
          child: Transform.scale(
            scale: 1 - dragProgress * 0.25,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(dragProgress > 0 ? 20 : 0),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: _onTapUp,
                onLongPressStart: (_) => _pause(),
                onLongPressEnd: (_) => _resume(),
                onVerticalDragUpdate: _onDragUpdate,
                onVerticalDragEnd: _onDragEnd,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Semantics(
                      image: true,
                      label: slide.semanticLabel,
                      child: Image.asset(
                        slide.asset,
                        fit: BoxFit.cover,
                        gaplessPlayback: true,
                        excludeFromSemantics: true,
                      ),
                    ),
                    if (_video case final video? when video.value.isInitialized)
                      ExcludeSemantics(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          clipBehavior: Clip.hardEdge,
                          child: SizedBox(
                            width: video.value.size.width,
                            height: video.value.size.height,
                            child: VideoPlayer(video),
                          ),
                        ),
                      ),
                    const _TopScrim(),
                    SafeArea(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                            child: AnimatedBuilder(
                              animation: _progress,
                              builder: (_, __) => _ProgressBars(
                                count: _slides.length,
                                index: _index,
                                progress: _progress.value,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              onPressed: _close,
                              tooltip: 'Close story',
                              icon: const Icon(Icons.close_rounded),
                              color: Colors.white,
                              iconSize: 26,
                            ),
                          ),
                          const Spacer(),
                          if (_isLast)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                              child: _CtaButton(
                                label: widget.story.cta.label,
                                onPressed: _onCta,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopScrim extends StatelessWidget {
  const _TopScrim();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: 140,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x59000000), Color(0x00000000)],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressBars extends StatelessWidget {
  const _ProgressBars({
    required this.count,
    required this.index,
    required this.progress,
  });

  final int count;
  final int index;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                minHeight: 3,
                value: i < index ? 1 : (i == index ? progress : 0),
                backgroundColor: Colors.white.withValues(alpha: 0.35),
                valueColor: const AlwaysStoppedAnimation(Colors.white),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _CtaButton extends StatelessWidget {
  const _CtaButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF0F0F1A),
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}
