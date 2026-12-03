import 'package:flutter/widgets.dart';

import '../stories/story.dart';

/// One campaign in the catalog. Each one is built twice: once in Flutter
/// code and once in the Digia Engage dashboard.
class Campaign {
  const Campaign({
    required this.id,
    required this.title,
    required this.kind,
    required this.summary,
    required this.story,
    required this.triggers,
    required this.nativeFiles,
    required this.nativeSteps,
    required this.digiaSteps,
  });

  final String id;
  final String title;

  /// Digia experience type and format, for example "Inline · Story".
  final String kind;
  final String summary;
  final Story story;
  final List<CampaignTrigger> triggers;

  /// Files that build the native version, shown in the source sheet.
  final List<String> nativeFiles;
  final List<String> nativeSteps;
  final List<String> digiaSteps;
}

/// A moment in the demo store where the campaign appears.
class CampaignTrigger {
  const CampaignTrigger({
    required this.label,
    required this.icon,
    required this.nativeScreen,
    required this.digiaScreen,
    required this.digiaSlot,
    required this.digiaCampaign,
    required this.digiaCampaignKey,
  });

  final String label;
  final IconData icon;

  /// Where the native tab shows it.
  final String nativeScreen;

  /// Screen name the Digia tab reports, matching the campaign's
  /// "On screen" trigger in the dashboard.
  final String digiaScreen;

  /// The `DigiaSlot` placement key the Digia campaign fills.
  final String digiaSlot;

  /// Name of the campaign in the Digia Engage dashboard.
  final String digiaCampaign;

  /// Key the dashboard assigned to that campaign.
  final String digiaCampaignKey;
}
