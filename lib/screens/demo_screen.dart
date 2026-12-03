import 'package:flutter/material.dart';

import '../brand/brand_marks.dart';
import '../campaigns/campaign.dart';
import '../digia/digia_service.dart';
import '../source/campaign_source.dart';
import '../store/campaign_layer.dart';
import '../store/store_shell.dart';
import '../theme/tokens.dart';

enum DemoTab { native, digia }

/// The same store twice: one tab with the campaign built in Flutter, one with
/// the campaign built in Digia.
class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key, required this.campaign});

  final Campaign campaign;

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  DemoTab _tab = DemoTab.native;

  late final _layers = {
    DemoTab.native: NativeCampaignLayer(widget.campaign),
    DemoTab.digia: DigiaCampaignLayer(widget.campaign),
  };
  final _navigators = {
    DemoTab.native: GlobalKey<NavigatorState>(),
    DemoTab.digia: GlobalKey<NavigatorState>(),
  };

  @override
  void initState() {
    super.initState();
    // After the first frame: the source layer is an ancestor and must not
    // rebuild while this screen is building.
    WidgetsBinding.instance.addPostFrameCallback((_) => _showSource());
  }

  @override
  void dispose() {
    // Leaving the demo: stop matching any store screen.
    DigiaService.reportScreen('catalog');
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => SourceController.instance.hide(),
    );
    super.dispose();
  }

  void _showSource() {
    if (!mounted) return;
    SourceController.instance.show(_layers[_tab]!.source, widget.campaign);
  }

  void _selectTab(DemoTab tab) {
    setState(() => _tab = tab);
    _showSource();
  }

  /// Back goes through the open tab's store first, then leaves the demo.
  Future<void> _onBack() async {
    final store = _navigators[_tab]!.currentState;
    if (store != null && await store.maybePop()) return;
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
        backgroundColor: AppColors.canvas,
        appBar: AppBar(
          toolbarHeight: 60,
          leading: IconButton(
            tooltip: 'Back to campaigns',
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
          titleSpacing: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.campaign.title),
              Text(
                'Same store, two builds',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.inkSecondary),
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                0,
                AppSpacing.gutter,
                AppSpacing.md,
              ),
              child: _TabSwitch(value: _tab, onChanged: _selectTab),
            ),
          ),
        ),
        body: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: IndexedStack(
            index: _tab.index,
            children: [
              for (final tab in DemoTab.values)
                StoreShell(
                  key: ValueKey(tab),
                  layer: _layers[tab]!,
                  navigatorKey: _navigators[tab]!,
                  active: _tab == tab,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Two-option segmented control with the Flutter and Digia marks.
class _TabSwitch extends StatelessWidget {
  const _TabSwitch({required this.value, required this.onChanged});

  final DemoTab value;
  final ValueChanged<DemoTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: AppColors.sunken,
        borderRadius: BorderRadius.all(AppRadii.md),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final half = constraints.maxWidth / 2;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: AppDurations.medium,
                curve: Curves.easeOutCubic,
                left: value == DemoTab.native ? 0 : half,
                top: 0,
                bottom: 0,
                width: half,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 6,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned.fill(
                child: Row(
                  children: [
                    _TabOption(
                      label: 'Native',
                      mark: const FlutterMark(size: 16),
                      selected: value == DemoTab.native,
                      onTap: () => onChanged(DemoTab.native),
                    ),
                    _TabOption(
                      label: 'Digia',
                      mark: const DigiaMark(size: 16, color: AppColors.digia),
                      selected: value == DemoTab.digia,
                      onTap: () => onChanged(DemoTab.digia),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TabOption extends StatelessWidget {
  const _TabOption({
    required this.label,
    required this.mark,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Widget mark;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: '$label tab',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              mark,
              const SizedBox(width: AppSpacing.sm),
              AnimatedDefaultTextStyle(
                duration: AppDurations.fast,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.ink : AppColors.inkSecondary,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
