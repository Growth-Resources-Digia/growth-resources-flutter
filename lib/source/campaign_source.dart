import 'package:flutter/material.dart';

import '../brand/brand_marks.dart';
import '../campaigns/campaign.dart';
import '../theme/tokens.dart';

/// Where the campaigns on screen come from. Every campaign type (story,
/// nudge, tooltip, PIP, game) is labelled through this one value, so a new
/// type needs no labelling code of its own.
enum CampaignSource {
  native(
    label: 'Flutter code',
    tag: 'NATIVE',
    color: AppColors.flutterBlue,
    tint: AppColors.flutterTint,
  ),
  digia(
    label: 'Live from Digia',
    tag: 'DIGIA',
    color: AppColors.digia,
    tint: AppColors.digiaTint,
  );

  const CampaignSource({
    required this.label,
    required this.tag,
    required this.color,
    required this.tint,
  });

  final String label;

  /// Short uppercase name for the side tab.
  final String tag;
  final Color color;
  final Color tint;

  Widget mark(double size) => switch (this) {
    CampaignSource.native => FlutterMark(size: size),
    CampaignSource.digia => DigiaMark(size: size, color: color),
  };
}

/// What the source layer shows. The demo screen sets it; everything outside
/// the demo leaves it empty, which hides the layer.
class SourceController extends ChangeNotifier {
  SourceController._();

  static final instance = SourceController._();

  CampaignSource? _source;
  Campaign? _campaign;
  bool _xray = false;
  bool _sheetOpen = false;

  /// Vertical position of the side tab, as a fraction of screen height.
  double _tabPosition = 0.62;

  CampaignSource? get source => _source;
  Campaign? get campaign => _campaign;
  bool get xray => _xray;

  /// The details sheet is open, so the side tab steps aside.
  bool get sheetOpen => _sheetOpen;
  double get tabPosition => _tabPosition;

  void show(CampaignSource source, Campaign campaign) {
    if (_source == source && identical(_campaign, campaign)) return;
    _source = source;
    _campaign = campaign;
    notifyListeners();
  }

  void hide() {
    if (_source == null) return;
    _source = null;
    _campaign = null;
    _xray = false;
    _sheetOpen = false;
    notifyListeners();
  }

  set xray(bool value) {
    if (_xray == value) return;
    _xray = value;
    notifyListeners();
  }

  set sheetOpen(bool value) {
    if (_sheetOpen == value) return;
    _sheetOpen = value;
    notifyListeners();
  }

  set tabPosition(double value) {
    _tabPosition = value.clamp(0.12, 0.88);
    notifyListeners();
  }
}
