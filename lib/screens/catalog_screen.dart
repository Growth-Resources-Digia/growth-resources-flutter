import 'package:flutter/material.dart';

import '../brand/brand_marks.dart';
import '../campaigns/campaign.dart';
import '../campaigns/campaign_catalog.dart';
import '../theme/tokens.dart';
import '../widgets/tag.dart';
import 'steps_screen.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                AppSpacing.lg,
                AppSpacing.gutter,
                AppSpacing.xl,
              ),
              sliver: SliverList.list(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: BrandLockup(markSize: 20),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Text(
                    'Campaign library',
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Each campaign runs twice in a demo store: once built in '
                    'Flutter code, once built in the Digia Engage dashboard.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppColors.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                0,
                AppSpacing.gutter,
                AppSpacing.xxl,
              ),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 440,
                  mainAxisExtent: 404,
                  mainAxisSpacing: AppSpacing.lg,
                  crossAxisSpacing: AppSpacing.lg,
                ),
                itemCount: CampaignCatalog.all.length,
                itemBuilder: (context, index) => CampaignCard(
                  campaign: CampaignCatalog.all[index],
                  onOpen: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          StepsScreen(campaign: CampaignCatalog.all[index]),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CampaignCard extends StatelessWidget {
  const CampaignCard({super.key, required this.campaign, required this.onOpen});

  final Campaign campaign;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(AppRadii.lg),
        side: BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 188, child: _StoryFan(campaign: campaign)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg + 2,
                  AppSpacing.lg,
                  AppSpacing.lg + 2,
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Tag(label: campaign.kind),
                    const SizedBox(height: AppSpacing.md),
                    Text(campaign.title, style: theme.textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.xs + 2),
                    Text(
                      campaign.summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          size: 18,
                          color: AppColors.inkTertiary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            '${campaign.triggers.length} triggers: '
                            '${campaign.triggers.map((t) => t.label).join(' · ')}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.inkSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        const _ArrowButton(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: AppColors.digia,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.arrow_forward_rounded,
        color: Colors.white,
        size: 18,
      ),
    );
  }
}

/// Three story cards fanned out over a dark backdrop, as the card's preview.
class _StoryFan extends StatelessWidget {
  const _StoryFan({required this.campaign});

  final Campaign campaign;

  @override
  Widget build(BuildContext context) {
    final slides = campaign.story.slides;
    final picks = [slides[1], slides[0], slides[3]];
    const angles = [-0.14, 0.0, 0.14];
    const offsets = [-74.0, 0.0, 74.0];
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.nightRaised, AppColors.night],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.hardEdge,
        children: [
          for (final i in [0, 2, 1])
            Transform.translate(
              offset: Offset(offsets[i], i == 1 ? 6 : 18),
              child: Transform.rotate(
                angle: angles[i],
                child: Container(
                  width: 92,
                  height: 152,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(AppRadii.md),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x66000000),
                        blurRadius: 18,
                        offset: Offset(0, 8),
                      ),
                    ],
                    image: DecorationImage(
                      image: ResizeImage(
                        AssetImage(picks[i].asset),
                        width: (92 * dpr).round(),
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
