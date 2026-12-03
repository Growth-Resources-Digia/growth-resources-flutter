import 'package:flutter/widgets.dart';

/// Colors for the "Digia x Flutter" theme.
///
/// Digia indigo and the warm neutrals come from the Digia Engage dashboard.
/// The blues come from the Flutter logo.
abstract final class AppColors {
  static const digia = Color(0xFF4945FF);
  static const digiaPressed = Color(0xFF3F3BE6);
  static const digiaTint = Color(0xFFE7E7FF);
  static const digiaTintDeep = Color(0xFFD4D3FF);

  static const flutterSky = Color(0xFF47C5FB);
  static const flutterBlue = Color(0xFF027DFD);
  static const flutterNavy = Color(0xFF00569E);
  static const flutterTint = Color(0xFFE3F4FE);

  static const night = Color(0xFF0B0A1F);
  static const nightRaised = Color(0xFF17163A);

  static const canvas = Color(0xFFFAFAF7);
  static const surface = Color(0xFFFFFFFF);
  static const sunken = Color(0xFFF4F3EE);
  static const border = Color(0xFFE8E6DE);
  static const borderStrong = Color(0xFFD6D3C7);

  static const ink = Color(0xFF0F0F1A);
  static const inkSecondary = Color(0xFF66667A);
  static const inkTertiary = Color(0xFF9A9AA8);

  static const success = Color(0xFF12A150);
  static const successTint = Color(0xFFE4F8DE);
  static const danger = Color(0xFFE5484D);
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const gutter = 20.0;
}

abstract final class AppRadii {
  static const sm = Radius.circular(10);
  static const md = Radius.circular(14);
  static const lg = Radius.circular(20);
  static const pill = Radius.circular(999);
}

abstract final class AppDurations {
  static const fast = Duration(milliseconds: 160);
  static const medium = Duration(milliseconds: 280);
  static const slow = Duration(milliseconds: 480);
}
