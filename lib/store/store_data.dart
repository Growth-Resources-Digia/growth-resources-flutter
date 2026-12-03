import 'package:flutter/material.dart';

enum ProductCategory {
  audio('Audio'),
  wearables('Wearables'),
  home('Home'),
  travel('Travel');

  const ProductCategory(this.label);
  final String label;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.pricePaise,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.icon,
    required this.tint,
    required this.ink,
  });

  final String id;
  final String name;
  final String tagline;
  final String description;

  /// Price in paise, so totals stay exact.
  final int pricePaise;
  final double rating;
  final int reviews;
  final ProductCategory category;
  final IconData icon;

  /// Background of the product art.
  final Color tint;

  /// Icon color on [tint].
  final Color ink;
}

/// The demo store's catalog. Basket is a made-up shop.
abstract final class StoreData {
  static const products = [
    Product(
      id: 'aria-headphones',
      name: 'Aria Headphones',
      tagline: 'Over-ear, noise cancelling',
      description:
          'Closed-back headphones with active noise cancelling and '
          '40 hours of battery. Fold flat into the included case.',
      pricePaise: 349900,
      rating: 4.7,
      reviews: 1284,
      category: ProductCategory.audio,
      icon: Icons.headphones_rounded,
      tint: Color(0xFFE7E7FF),
      ink: Color(0xFF4945FF),
    ),
    Product(
      id: 'pulse-watch',
      name: 'Pulse Watch',
      tagline: 'Fitness and sleep tracking',
      description:
          'Tracks heart rate, sleep and 30 workout types. Five-day '
          'battery and a band you can swap without tools.',
      pricePaise: 599900,
      rating: 4.5,
      reviews: 862,
      category: ProductCategory.wearables,
      icon: Icons.watch_rounded,
      tint: Color(0xFFE3F4FE),
      ink: Color(0xFF027DFD),
    ),
    Product(
      id: 'bass-speaker',
      name: 'Bass Speaker',
      tagline: 'Portable, waterproof',
      description:
          'A palm-sized speaker with a passive bass radiator. '
          'IP67 rated and 18 hours of playback.',
      pricePaise: 279900,
      rating: 4.6,
      reviews: 2041,
      category: ProductCategory.audio,
      icon: Icons.speaker_rounded,
      tint: Color(0xFFFFEBE5),
      ink: Color(0xFFE5533D),
    ),
    Product(
      id: 'trail-backpack',
      name: 'Trail Backpack',
      tagline: '28 litres, laptop sleeve',
      description:
          'Water-resistant shell, padded 16-inch laptop sleeve and '
          'a luggage strap for trolley handles.',
      pricePaise: 229900,
      rating: 4.4,
      reviews: 517,
      category: ProductCategory.travel,
      icon: Icons.backpack_rounded,
      tint: Color(0xFFE2F5EC),
      ink: Color(0xFF0B8A6A),
    ),
    Product(
      id: 'brew-kettle',
      name: 'Brew Kettle',
      tagline: 'Gooseneck, temperature control',
      description:
          'Holds any temperature from 40 to 100 °C for an hour. '
          'The gooseneck spout gives a slow, even pour.',
      pricePaise: 189900,
      rating: 4.8,
      reviews: 391,
      category: ProductCategory.home,
      icon: Icons.coffee_maker_rounded,
      tint: Color(0xFFFFF3D6),
      ink: Color(0xFFB7791F),
    ),
    Product(
      id: 'glow-lamp',
      name: 'Glow Lamp',
      tagline: 'Dimmable desk light',
      description:
          'Warm-to-cool white with a touch dimmer and a USB-C port '
          'in the base for charging your phone.',
      pricePaise: 129900,
      rating: 4.3,
      reviews: 244,
      category: ProductCategory.home,
      icon: Icons.light_rounded,
      tint: Color(0xFFF3E8FF),
      ink: Color(0xFF8B3FD9),
    ),
  ];

  static const deliveryPaise = 4900;
  static const freeDeliveryFromPaise = 199900;
}

String formatRupees(int paise) {
  final rupees = paise ~/ 100;
  final digits = rupees.toString();
  // Indian grouping: last three digits, then pairs.
  if (digits.length <= 3) return '₹$digits';
  final last3 = digits.substring(digits.length - 3);
  var rest = digits.substring(0, digits.length - 3);
  final groups = <String>[];
  while (rest.length > 2) {
    groups.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) groups.insert(0, rest);
  return '₹${groups.join(',')},$last3';
}
