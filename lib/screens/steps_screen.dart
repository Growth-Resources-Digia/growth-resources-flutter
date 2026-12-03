import 'package:flutter/material.dart';

import '../brand/brand_marks.dart';
import '../campaigns/campaign.dart';
import '../theme/tokens.dart';
import '../widgets/code_text.dart';
import '../widgets/tag.dart';
import 'demo_screen.dart';

/// How to trigger the campaign in both tabs. The demo stays locked until the
/// reader confirms they have read every step. The confirmation resets on
/// every visit.
class StepsScreen extends StatefulWidget {
  const StepsScreen({super.key, required this.campaign});

  final Campaign campaign;

  @override
  State<StepsScreen> createState() => _StepsScreenState();
}

class _StepsScreenState extends State<StepsScreen> {
  bool _confirmed = false;

  void _openDemo() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => DemoScreen(campaign: widget.campaign),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final campaign = widget.campaign;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Before you start')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.gutter,
          AppSpacing.sm,
          AppSpacing.gutter,
          AppSpacing.xxl,
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Tag(label: campaign.kind),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(campaign.title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'The demo has two tabs with the same store. Read the steps for '
            'both before you open it.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.inkSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _TriggerTable(triggers: campaign.triggers),
          const SizedBox(height: AppSpacing.lg),
          _StepsCard(
            badge: const FlutterMark(size: 18),
            title: 'Native tab',
            subtitle: 'Built with Flutter widgets',
            accent: AppColors.flutterBlue,
            steps: campaign.nativeSteps,
          ),
          const SizedBox(height: AppSpacing.lg),
          _StepsCard(
            badge: const DigiaMark(size: 18, color: AppColors.digia),
            title: 'Digia tab',
            subtitle: 'Built in the Digia Engage dashboard',
            accent: AppColors.digia,
            steps: campaign.digiaSteps,
          ),
        ],
      ),
      bottomNavigationBar: _ConfirmBar(
        confirmed: _confirmed,
        onChanged: (value) => setState(() => _confirmed = value),
        onContinue: _openDemo,
      ),
    );
  }
}

class _TriggerTable extends StatelessWidget {
  const _TriggerTable({required this.triggers});

  final List<CampaignTrigger> triggers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.sunken,
        borderRadius: BorderRadius.all(AppRadii.lg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Where it appears', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.md),
            for (final (i, trigger) in triggers.indexed) ...[
              if (i > 0) const SizedBox(height: AppSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.all(AppRadii.sm),
                    ),
                    child: Icon(trigger.icon, size: 20, color: AppColors.ink),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(trigger.label, style: theme.textTheme.titleSmall),
                        const SizedBox(height: 2),
                        CodeText(
                          'Screen `${trigger.digiaScreen}` fills slot '
                          '`${trigger.digiaSlot}`',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.inkSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StepsCard extends StatelessWidget {
  const _StepsCard({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.steps,
  });

  final Widget badge;
  final String title;
  final String subtitle;
  final Color accent;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.all(AppRadii.lg),
        border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    borderRadius: const BorderRadius.all(AppRadii.sm),
                  ),
                  child: badge,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleMedium),
                      Text(
                        subtitle,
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
            for (final (i, step) in steps.indexed)
              Padding(
                padding: EdgeInsets.only(top: i == 0 ? 0 : AppSpacing.md + 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: accent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: CodeText(
                          step,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.ink,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ConfirmBar extends StatelessWidget {
  const _ConfirmBar({
    required this.confirmed,
    required this.onChanged,
    required this.onContinue,
  });

  final bool confirmed;
  final ValueChanged<bool> onChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            AppSpacing.sm,
            AppSpacing.gutter,
            AppSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MergeSemantics(
                child: InkWell(
                  borderRadius: const BorderRadius.all(AppRadii.sm),
                  onTap: () => onChanged(!confirmed),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Checkbox(
                          value: confirmed,
                          onChanged: (value) => onChanged(value ?? false),
                        ),
                        Expanded(
                          child: Text(
                            'I have read all the steps',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              FilledButton(
                onPressed: confirmed ? onContinue : null,
                child: const Text('Open the demo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
