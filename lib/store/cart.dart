import 'package:flutter/widgets.dart';

import 'store_data.dart';

class CartLine {
  const CartLine(this.product, this.quantity);

  final Product product;
  final int quantity;

  int get totalPaise => product.pricePaise * quantity;
}

/// Cart for one tab of the demo. Each tab has its own, so the two stores
/// never share state.
class Cart extends ChangeNotifier {
  final Map<String, int> _quantities = {};

  List<CartLine> get lines => [
    for (final product in StoreData.products)
      if ((_quantities[product.id] ?? 0) > 0)
        CartLine(product, _quantities[product.id]!),
  ];

  int get itemCount => _quantities.values.fold(0, (sum, q) => sum + q);

  bool get isEmpty => itemCount == 0;

  int get subtotalPaise => lines.fold(0, (sum, line) => sum + line.totalPaise);

  int get deliveryPaise => subtotalPaise >= StoreData.freeDeliveryFromPaise
      ? 0
      : StoreData.deliveryPaise;

  int get totalPaise => isEmpty ? 0 : subtotalPaise + deliveryPaise;

  int quantityOf(Product product) => _quantities[product.id] ?? 0;

  void add(Product product) => setQuantity(product, quantityOf(product) + 1);

  void setQuantity(Product product, int quantity) {
    if (quantity <= 0) {
      _quantities.remove(product.id);
    } else {
      _quantities[product.id] = quantity.clamp(1, 9);
    }
    notifyListeners();
  }

  void clear() {
    _quantities.clear();
    notifyListeners();
  }
}

/// Makes the tab's [Cart] available to every store screen in that tab.
class CartScope extends InheritedNotifier<Cart> {
  const CartScope({super.key, required Cart cart, required super.child})
    : super(notifier: cart);

  static Cart of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CartScope>()!.notifier!;

  /// Reads the cart without rebuilding when it changes.
  static Cart read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<CartScope>()!.notifier!;
}
