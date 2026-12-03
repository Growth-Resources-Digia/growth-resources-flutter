import 'package:flutter/material.dart';

import '../../theme/tokens.dart';
import '../campaign_layer.dart';
import '../cart.dart';
import '../pages/cart_page.dart';
import '../store_shell.dart';

/// Cart icon with the item count, used in store headers.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = CartScope.of(context).itemCount;
    return IconButton(
      tooltip: count == 0 ? 'Cart, empty' : 'Cart, $count items',
      onPressed: () => pushStorePage<void>(
        context,
        StoreScreen.cart,
        (_) => const CartPage(),
      ),
      icon: Badge(
        isLabelVisible: count > 0,
        backgroundColor: AppColors.digia,
        label: Text('$count'),
        child: const Icon(Icons.shopping_bag_outlined, size: 26),
      ),
    );
  }
}
