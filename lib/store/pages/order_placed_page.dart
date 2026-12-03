import 'package:flutter/material.dart';

import '../../theme/tokens.dart';
import '../store_data.dart';
import '../store_shell.dart';

class PlacedOrder {
  const PlacedOrder({
    required this.number,
    required this.itemCount,
    required this.totalPaise,
  });

  final String number;
  final int itemCount;
  final int totalPaise;
}

/// Order confirmation. Carries the campaign's second trigger.
class OrderPlacedPage extends StatelessWidget {
  const OrderPlacedPage({super.key, required this.order});

  final PlacedOrder order;

  @override
  Widget build(BuildContext context) {
    final layer = CampaignLayerScope.of(context);
    final theme = Theme.of(context);
    final items = order.itemCount == 1 ? '1 item' : '${order.itemCount} items';

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Order placed'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              AppSpacing.sm,
              AppSpacing.gutter,
              AppSpacing.xl,
            ),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.all(AppRadii.lg),
                border: Border.fromBorderSide(
                  BorderSide(color: AppColors.border),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.successTint,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: AppColors.success,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Thanks, your order is in',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Order ${order.number} · $items · '
                      '${formatRupees(order.totalPaise)}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Arrives in 2 to 4 days',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              0,
              AppSpacing.gutter,
              AppSpacing.md,
            ),
            child: Text('While you wait', style: theme.textTheme.titleMedium),
          ),
          layer.orderStories(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              AppSpacing.xl,
              AppSpacing.gutter,
              0,
            ),
            child: OutlinedButton(
              onPressed: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
              child: const Text('Continue shopping'),
            ),
          ),
        ],
      ),
    );
  }
}
