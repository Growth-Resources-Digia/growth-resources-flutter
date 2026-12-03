import 'package:flutter/material.dart';

import '../store_data.dart';

/// Product image: the product's icon on its tint, with a soft highlight.
class ProductArt extends StatelessWidget {
  const ProductArt({
    super.key,
    required this.product,
    this.iconSize = 56,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  final Product product;
  final double iconSize;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(-0.6, -0.7),
            radius: 1.2,
            colors: [
              Color.lerp(product.tint, Colors.white, 0.55)!,
              product.tint,
            ],
          ),
        ),
        child: Center(
          child: Icon(
            product.icon,
            size: iconSize,
            color: product.ink,
            semanticLabel: product.name,
          ),
        ),
      ),
    );
  }
}
