import 'package:flutter/material.dart';

import 'campaign_source.dart';

/// Wraps a campaign surface. With X-ray on, it draws the source colour
/// around the surface and tags it with what built it. Layout never changes.
///
/// Use it for every surface the app places: slots, anchors and native
/// overlays. Overlays Digia draws by itself are covered by the source layer.
class SourceOutline extends StatelessWidget {
  const SourceOutline({
    super.key,
    required this.source,
    required this.label,
    required this.child,
  });

  final CampaignSource source;

  /// What built the surface, for example "DigiaSlot · home_stories".
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final controller = SourceController.instance;
    return ListenableBuilder(
      listenable: controller,
      child: child,
      builder: (context, child) {
        final on = controller.xray;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            child!,
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: on ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: source.color.withValues(alpha: 0.06),
                      border: Border.all(color: source.color, width: 2),
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                    ),
                  ),
                ),
              ),
            ),
            if (on)
              Positioned(
                top: 0,
                left: 0,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: source.color,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(6),
                        bottomRight: Radius.circular(6),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      child: Text(
                        label,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
