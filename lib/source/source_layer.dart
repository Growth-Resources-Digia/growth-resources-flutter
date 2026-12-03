import 'package:flutter/material.dart';

import '../theme/tokens.dart';
import 'campaign_source.dart';
import 'source_sheet.dart';

/// Labels where the on-screen campaigns come from.
///
/// It sits above `DigiaHost` in `MaterialApp.builder`, so nothing covers it:
/// not Digia's overlays (nudges, tooltips, PIP, story viewers, games) and
/// not the app's own. That one placement covers every campaign type.
class SourceLayer extends StatelessWidget {
  const SourceLayer({super.key, required this.navigatorKey});

  /// Used to open the details sheet, since this layer sits above the
  /// navigator.
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) {
    final controller = SourceController.instance;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final source = controller.source;
        return Stack(
          fit: StackFit.expand,
          children: [
            IgnorePointer(
              child: AnimatedOpacity(
                opacity: source == null ? 0 : 1,
                duration: AppDurations.medium,
                child: AnimatedContainer(
                  duration: AppDurations.medium,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: (source?.color ?? Colors.transparent).withValues(
                        alpha: 0.9,
                      ),
                      width: 3,
                    ),
                  ),
                ),
              ),
            ),
            if (source != null && !controller.sheetOpen)
              _SideTab(
                source: source,
                position: controller.tabPosition,
                onTap: () => _openDetails(source),
                onDrag: (dy) {
                  final height = MediaQuery.sizeOf(context).height;
                  controller.tabPosition = controller.tabPosition + dy / height;
                },
              ),
          ],
        );
      },
    );
  }

  Future<void> _openDetails(CampaignSource source) async {
    final controller = SourceController.instance;
    final campaign = controller.campaign;
    // The overlay sits inside the navigator, so a context from it can open
    // routes. The navigator key's own context sits above the navigator.
    final context = navigatorKey.currentState?.overlay?.context;
    if (campaign == null || context == null) return;
    controller.sheetOpen = true;
    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (_) => SourceSheet(source: source, campaign: campaign),
    );
    controller.sheetOpen = false;
  }
}

class _SideTab extends StatelessWidget {
  const _SideTab({
    required this.source,
    required this.position,
    required this.onTap,
    required this.onDrag,
  });

  final CampaignSource source;
  final double position;
  final VoidCallback onTap;
  final ValueChanged<double> onDrag;

  static const _width = 30.0;
  static const _height = 104.0;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).height;
    return Positioned(
      left: 0,
      top: position * screen - _height / 2,
      child: Semantics(
        button: true,
        label: 'Campaign source: ${source.label}. Show details.',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          onVerticalDragUpdate: (details) => onDrag(details.delta.dy),
          child: AnimatedContainer(
            duration: AppDurations.medium,
            curve: Curves.easeOutCubic,
            width: _width,
            height: _height,
            decoration: BoxDecoration(
              color: source.color,
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(12),
              ),
              boxShadow: [
                BoxShadow(
                  color: source.color.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: AppDurations.medium,
              child: Column(
                key: ValueKey(source),
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: source.mark(12),
                  ),
                  const SizedBox(height: 8),
                  RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      source.tag,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.6,
                        color: Colors.white,
                        decoration: TextDecoration.none,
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
