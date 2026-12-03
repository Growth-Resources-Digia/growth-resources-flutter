import 'package:flutter/material.dart';

import '../campaigns/campaign.dart';
import '../digia/digia_service.dart';
import '../theme/tokens.dart';
import '../widgets/code_text.dart';
import 'campaign_source.dart';

/// Explains where this tab's campaigns come from and how they change.
class SourceSheet extends StatelessWidget {
  const SourceSheet({super.key, required this.source, required this.campaign});

  final CampaignSource source;
  final Campaign campaign;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDigia = source == CampaignSource.digia;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            0,
            AppSpacing.gutter,
            AppSpacing.xl,
          ),
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: source.tint,
                    borderRadius: const BorderRadius.all(AppRadii.md),
                  ),
                  child: source.mark(22),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(source.label, style: theme.textTheme.titleLarge),
                      Text(
                        campaign.title,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.inkSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              isDigia
                  ? 'Everything in this tab is built in the Digia Engage '
                        'dashboard. The app downloads it when it starts and '
                        'the SDK draws it with Flutter widgets.'
                  : 'Everything in this tab is Flutter code compiled into '
                        'the app.',
              style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.ink),
            ),
            const SizedBox(height: AppSpacing.lg),
            _Callout(
              source: source,
              icon: isDigia ? Icons.bolt_rounded : Icons.inventory_2_outlined,
              text: isDigia
                  ? 'To change it, edit the campaign in the dashboard. The '
                        'app shows the edit on its next launch, with no new '
                        'build.'
                  : 'To change it, edit the code, build the app and ship a '
                        'store release.',
            ),
            if (isDigia) ...[
              const SizedBox(height: AppSpacing.sm),
              _StatusRow(),
            ],
            const SizedBox(height: AppSpacing.xl),
            Text(
              isDigia ? 'Campaigns in the dashboard' : 'Built from',
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: AppSpacing.md),
            if (isDigia)
              for (final trigger in campaign.triggers)
                _DetailCard(
                  title: trigger.digiaCampaign,
                  lines: [
                    'Key `${trigger.digiaCampaignKey}`',
                    'Screen `${trigger.digiaScreen}` fills slot '
                        '`${trigger.digiaSlot}`',
                  ],
                )
            else ...[
              _DetailCard(
                title: 'Source files',
                lines: [for (final file in campaign.nativeFiles) '`$file`'],
              ),
              _DetailCard(
                title: 'Where it appears',
                lines: [
                  for (final trigger in campaign.triggers) trigger.nativeScreen,
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            _XrayToggle(source: source),
          ],
        ),
      ),
    );
  }
}

class _Callout extends StatelessWidget {
  const _Callout({
    required this.source,
    required this.icon,
    required this.text,
  });

  final CampaignSource source;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: source.tint,
        borderRadius: const BorderRadius.all(AppRadii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md + 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: source.color),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                text,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ready = DigiaService.isReady;
    final text = ready
        ? 'SDK connected. Campaigns were fetched at launch.'
        : DigiaService.isConfigured
        ? 'SDK could not start. Check the debug log.'
        : 'SDK off. No access key in this build.';
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: ready ? AppColors.success : AppColors.danger,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.inkSecondary),
          ),
        ),
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.title, required this.lines});

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.sunken,
          borderRadius: BorderRadius.all(AppRadii.md),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md + 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall),
              for (final line in lines) ...[
                const SizedBox(height: AppSpacing.xs),
                CodeText(
                  line,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.inkSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _XrayToggle extends StatelessWidget {
  const _XrayToggle({required this.source});

  final CampaignSource source;

  @override
  Widget build(BuildContext context) {
    final controller = SourceController.instance;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => SwitchListTile.adaptive(
        contentPadding: EdgeInsets.zero,
        activeTrackColor: source.color,
        value: controller.xray,
        onChanged: (value) => controller.xray = value,
        title: const Text('X-ray'),
        subtitle: const Text(
          'Outline every campaign surface and label its source.',
        ),
      ),
    );
  }
}
