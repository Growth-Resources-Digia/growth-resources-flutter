import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'story.dart';
import 'story_viewer.dart';

/// Size of the story cards, in a 360-wide design frame. The Digia campaign
/// uses the same numbers (height 186, aspect ratio 0.6, corner radius 14,
/// spacing 12).
///
/// Digia draws inline canvases in a 360-wide frame and scales them to the
/// slot's width, so the native strip scales by the same factor to stay
/// identical on every screen size.
abstract final class StoryStripMetrics {
  static const designWidth = 360.0;
  static const cardHeight = 186.0;
  static const aspectRatio = 0.6;
  static const radius = 14.0;

  /// Gap between cards, also used as the strip's side padding.
  static const spacing = 12.0;
}

/// A horizontal row of story cards. Tapping a card opens the viewer there.
class StoryStrip extends StatelessWidget {
  const StoryStrip({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = constraints.maxWidth / StoryStripMetrics.designWidth;
        final height = StoryStripMetrics.cardHeight * scale;
        final width = height * StoryStripMetrics.aspectRatio;
        final spacing = StoryStripMetrics.spacing * scale;

        return SizedBox(
          height: height,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: spacing),
            itemCount: story.slides.length,
            separatorBuilder: (_, __) => SizedBox(width: spacing),
            itemBuilder: (context, index) {
              final slide = story.slides[index];
              return Semantics(
                button: true,
                label: 'Open story ${index + 1} of ${story.slides.length}',
                child: GestureDetector(
                  onTap: () =>
                      openStoryViewer(context, story, initialIndex: index),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      StoryStripMetrics.radius * scale,
                    ),
                    child: SizedBox(
                      width: width,
                      height: height,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            slide.asset,
                            fit: BoxFit.cover,
                            cacheWidth: (width * dpr).round(),
                            excludeFromSemantics: true,
                          ),
                          if (slide.video case final video?)
                            _CardVideo(asset: video),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// Plays a video slide inside its strip card, muted and looping, the way the
/// Digia rail plays video cards. The poster underneath shows until the first
/// frame is ready, or if the video can't load.
class _CardVideo extends StatefulWidget {
  const _CardVideo({required this.asset});

  final String asset;

  @override
  State<_CardVideo> createState() => _CardVideoState();
}

class _CardVideoState extends State<_CardVideo> {
  late final VideoPlayerController _controller = VideoPlayerController.asset(
    widget.asset,
    videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
  );

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      await _controller.initialize();
      await _controller.setVolume(0);
      await _controller.setLooping(true);
      await _controller.play();
    } catch (error) {
      debugPrint('Story card video failed to load: $error');
      return;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) return const SizedBox.shrink();
    final size = _controller.value.size;
    return FittedBox(
      fit: BoxFit.cover,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: VideoPlayer(_controller),
      ),
    );
  }
}
