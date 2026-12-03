/// A story: a sequence of full-screen slides with an optional button.
///
/// The native tab plays these from bundled assets. The Digia campaign uses
/// the same images and video, hosted publicly, so both tabs show identical
/// content.
class Story {
  const Story({required this.id, required this.slides, required this.cta});

  final String id;
  final List<StorySlide> slides;

  /// Shown on the last slide only.
  final StoryCta cta;
}

class StorySlide {
  const StorySlide({
    required this.asset,
    required this.semanticLabel,
    this.video,
    this.duration = const Duration(seconds: 5),
  });

  /// Image for the slide. For a video slide, this is the poster shown on the
  /// strip card and behind the video while it loads.
  final String asset;
  final String semanticLabel;

  /// Bundled video asset. When set, the slide plays for the video's length.
  final String? video;

  /// How long an image slide shows, and the fallback if a video can't load.
  final Duration duration;
}

class StoryCta {
  const StoryCta({required this.label, required this.couponCode});

  final String label;
  final String couponCode;
}
