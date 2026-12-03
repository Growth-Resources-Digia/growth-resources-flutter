import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:growth_resources_flutter/theme/app_theme.dart';

/// Loads the bundled Inter faces so text renders with real glyphs in
/// screenshots instead of the test font's boxes.
Future<void> loadAppFonts() async {
  final loader = FontLoader('Inter');
  for (final weight in [400, 500, 600, 700, 800]) {
    loader.addFont(rootBundle.load('assets/fonts/Inter-$weight.ttf'));
  }
  await loader.load();
}

/// Sizes the test window like a 390 x 844 phone.
void usePhoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Widget wrapInApp(Widget child) => MaterialApp(
  theme: AppTheme.light(),
  debugShowCheckedModeBanner: false,
  home: child,
);
