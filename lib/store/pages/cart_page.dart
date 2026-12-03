import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/tokens.dart';
import '../campaign_layer.dart';
import '../cart.dart';
import '../store_data.dart';
import '../widgets/product_art.dart';
import 'order_placed_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void _placeOrder(BuildContext context, Cart cart) {
    final order = PlacedOrder(
      number: 'BK-${2000 + math.Random().nextInt(8000)}',
      itemCount: cart.itemCount,
      totalPaise: cart.totalPaise,
    );
    cart.clear();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: StoreScreen.orderPlaced.id),
        builder: (_) => OrderPlacedPage(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Your cart')),
      body: cart.isEmpty
          ? const _EmptyCart()
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                AppSpacing.sm,
                AppSpacing.gutter,
                AppSpacing.xxl,
              ),
              children: [
                for (final line in cart.lines) ...[
                  _CartLineRow(line: line),
                  const SizedBox(height: AppSpacing.md),
                ],
                const SizedBox(height: AppSpacing.sm),
                const Divider(),
                const SizedBox(height: AppSpacing.lg),
                _SummaryRow(
                  label: 'Subtotal',
                  value: formatRupees(cart.subtotalPaise),
                ),
                const SizedBox(height: AppSpacing.sm),
                _SummaryRow(
                  label: 'Delivery',
                  value: cart.deliveryPaise == 0
                      ? 'Free'
                      : formatRupees(cart.deliveryPaise),
                ),
                const SizedBox(height: AppSpacing.md),
                _SummaryRow(
                  label: 'Total',
                  value: formatRupees(cart.totalPaise),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : DecoratedBox(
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
                  child: FilledButton(
                    onPressed: () => _placeOrder(context, cart),
                    child: Text(
                      'Place order · ${formatRupees(cart.totalPaise)}',
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _CartLineRow extends StatelessWidget {
  const _CartLineRow({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = CartScope.read(context);
    final product = line.product;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.all(AppRadii.md),
        border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              height: 64,
              child: ProductArt(
                product: product,
                iconSize: 30,
                borderRadius: const BorderRadius.all(AppRadii.sm),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    formatRupees(line.totalPaise),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            _Stepper(
              quantity: line.quantity,
              productName: product.name,
              onChanged: (q) => cart.setQuantity(product, q),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.quantity,
    required this.productName,
    required this.onChanged,
  });

  final int quantity;
  final String productName;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.sunken,
        borderRadius: BorderRadius.all(AppRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: quantity == 1
                ? 'Remove $productName'
                : 'One less $productName',
            onPressed: () => onChanged(quantity - 1),
            icon: Icon(
              quantity == 1
                  ? Icons.delete_outline_rounded
                  : Icons.remove_rounded,
              size: 18,
            ),
          ),
          Text(
            '$quantity',
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'One more $productName',
            onPressed: quantity >= 9 ? null : () => onChanged(quantity + 1),
            icon: const Icon(Icons.add_rounded, size: 18),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.style});

  final String label;
  final String value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final base =
        style ??
        Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.ink);
    return Row(
      children: [
        Expanded(child: Text(label, style: base)),
        Text(value, style: base),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.shopping_bag_outlined,
              size: 48,
              color: AppColors.inkTertiary,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Your cart is empty', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Add something from the store to place an order.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xl),
            OutlinedButton(
              style: OutlinedButton.styleFrom(minimumSize: const Size(180, 48)),
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back to the store'),
            ),
          ],
        ),
      ),
    );
  }
}
