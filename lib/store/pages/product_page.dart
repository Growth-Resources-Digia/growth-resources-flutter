import 'package:flutter/material.dart';

import '../../theme/tokens.dart';
import '../cart.dart';
import '../store_data.dart';
import '../store_shell.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_art.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = CartScope.of(context);
    final inCart = cart.quantityOf(product);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.category.label),
        actions: const [
          CartButton(),
          SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.gutter,
          AppSpacing.sm,
          AppSpacing.gutter,
          AppSpacing.xxl,
        ),
        children: [
          AspectRatio(
            aspectRatio: 1.15,
            child: Hero(
              tag: CampaignLayerScope.productHeroTag(context, product.id),
              child: ProductArt(
                product: product,
                iconSize: 120,
                borderRadius: const BorderRadius.all(AppRadii.lg),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(product.name, style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(
            product.tagline,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.inkSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                size: 18,
                color: Color(0xFFF5A623),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text('${product.rating}', style: theme.textTheme.titleSmall),
              const SizedBox(width: AppSpacing.xs + 2),
              Text(
                '${product.reviews} reviews',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.inkSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            formatRupees(product.pricePaise),
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.lg),
          Text(
            product.description,
            style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: AppSpacing.lg),
          const _InfoRow(
            icon: Icons.local_shipping_outlined,
            text: 'Arrives in 2 to 4 days',
          ),
          const SizedBox(height: AppSpacing.sm),
          const _InfoRow(
            icon: Icons.replay_rounded,
            text: 'Free returns within 10 days',
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              AppSpacing.md,
              AppSpacing.gutter,
              AppSpacing.md,
            ),
            child: FilledButton.icon(
              onPressed: () {
                cart.add(product);
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('${product.name} added to cart'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
              },
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: Text(
                inCart == 0 ? 'Add to cart' : 'Add another ($inCart in cart)',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.inkSecondary),
        const SizedBox(width: AppSpacing.sm + 2),
        Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.ink),
        ),
      ],
    );
  }
}
