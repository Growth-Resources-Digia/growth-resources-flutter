import 'package:digia_engage/digia_engage.dart';
import 'package:flutter/material.dart';

import '../brand/brand_marks.dart';
import '../campaigns/campaign.dart';
import '../digia/digia_service.dart';
import '../source/campaign_source.dart';
import '../source/source_outline.dart';
import '../stories/story_strip.dart';
import '../theme/tokens.dart';

/// Store screens that can carry a campaign trigger.
enum StoreScreen {
  home('home'),
  product('product'),
  cart('cart'),
  orderPlaced('order_placed');

  const StoreScreen(this.id);
  final String id;
}

/// What differs between the two tabs. The store UI is shared; only the
/// campaign surfaces and screen reporting change.
abstract class CampaignLayer {
  const CampaignLayer(this.campaign);

  final Campaign campaign;

  /// Short name used for logs and screen names.
  String get id;

  /// Where this tab's campaigns come from.
  CampaignSource get source;

  Widget homeStories(BuildContext context);

  Widget orderStories(BuildContext context);

  /// Called with the visible store screen whenever it changes while this
  /// tab is showing.
  void onScreen(StoreScreen screen);
}

/// The campaign written in Flutter. It ships inside the app binary.
class NativeCampaignLayer extends CampaignLayer {
  const NativeCampaignLayer(super.campaign);

  @override
  String get id => 'native';

  @override
  CampaignSource get source => CampaignSource.native;

  @override
  Widget homeStories(BuildContext context) => _strip();

  @override
  Widget orderStories(BuildContext context) => _strip();

  Widget _strip() => SourceOutline(
    source: source,
    label: 'StoryStrip · lib/stories/story_strip.dart',
    child: StoryStrip(story: campaign.story),
  );

  /// Reports a `native_` screen name. No Digia campaign targets these, so
  /// nothing from Digia appears while this tab is open.
  @override
  void onScreen(StoreScreen screen) =>
      DigiaService.reportScreen('native_${screen.id}');
}

/// The campaign built in the Digia Engage dashboard and drawn by the SDK.
class DigiaCampaignLayer extends CampaignLayer {
  const DigiaCampaignLayer(super.campaign);

  @override
  String get id => 'digia';

  @override
  CampaignSource get source => CampaignSource.digia;

  @override
  Widget homeStories(BuildContext context) => _slot(campaign.triggers[0]);

  @override
  Widget orderStories(BuildContext context) => _slot(campaign.triggers[1]);

  /// The Digia story strip pads itself, so only the notices get the page
  /// gutter.
  Widget _slot(CampaignTrigger trigger) {
    if (!DigiaService.isReady) {
      return _SlotNotice(
        message: DigiaService.isConfigured
            ? 'Digia Engage could not start. Check the debug log.'
            : 'Digia Engage is off. Add your access key to '
                  'config/digia.json and run with '
                  '--dart-define-from-file=config/digia.json.',
      );
    }
    return SourceOutline(
      source: source,
      label: 'DigiaSlot · ${trigger.digiaSlot}',
      child: DigiaSlot(
        trigger.digiaSlot,
        placeholder: _SlotNotice(
          message:
              'Waiting for Digia to fill ${trigger.digiaSlot}. '
              'The first load needs a network connection.',
        ),
      ),
    );
  }

  @override
  void onScreen(StoreScreen screen) =>
      DigiaService.reportScreen('digia_${screen.id}');
}

class _SlotNotice extends StatelessWidget {
  const _SlotNotice({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.digiaTint.withValues(alpha: 0.5),
          borderRadius: const BorderRadius.all(AppRadii.md),
          border: Border.all(color: AppColors.digiaTintDeep),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md + 2),
          child: Row(
            children: [
              const DigiaMark(size: 20, color: AppColors.digia),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.digiaPressed,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
