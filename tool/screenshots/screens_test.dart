// Renders every screen to PNG for design review. Not part of `flutter test`.
//
// flutter test tool/screenshots/screens_test.dart --update-goldens
// Output lands in tool/screenshots/out/ (git-ignored).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:growth_resources_flutter/campaigns/campaign_catalog.dart';
import 'package:growth_resources_flutter/screens/catalog_screen.dart';
import 'package:growth_resources_flutter/screens/demo_screen.dart';
import 'package:growth_resources_flutter/screens/splash_screen.dart';
import 'package:growth_resources_flutter/screens/steps_screen.dart';
import 'package:growth_resources_flutter/stories/story_strip.dart';

import '../../test/test_utils.dart';

/// The test renderer has no icon or monospace fonts. Load the SDK's copies
/// so the renders show real glyphs. Roboto stands in for monospace here.
Future<void> _loadReviewFonts() async {
  await loadAppFonts();
  final root = Platform.environment['FLUTTER_ROOT']!;
  final fonts = '$root/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String name) async =>
      ByteData.sublistView(await File('$fonts/$name').readAsBytes());
  await (FontLoader(
    'MaterialIcons',
  )..addFont(read('MaterialIcons-Regular.otf'))).load();
  await (FontLoader('monospace')..addFont(read('Roboto-Medium.ttf'))).load();
}

/// Lets asset images finish decoding before a render.
Future<void> _precache(WidgetTester tester) async {
  await tester.pump();
  await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
  await tester.pump();
}

Future<void> _shot(WidgetTester tester, String name) async {
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('out/$name.png'),
  );
}

void main() {
  setUpAll(_loadReviewFonts);

  testWidgets('splash', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(wrapInApp(const SplashScreen()));
    await tester.pump(const Duration(milliseconds: 1400));
    await _shot(tester, '1_splash');
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });

  testWidgets('catalog', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(wrapInApp(const CatalogScreen()));
    await _precache(tester);
    await _shot(tester, '2_catalog');
  });

  testWidgets('steps', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      wrapInApp(const StepsScreen(campaign: CampaignCatalog.yearReview)),
    );
    await _precache(tester);
    await _shot(tester, '3_steps');
    await tester.tap(find.text('I have read all the steps'));
    await tester.pump();
    await tester.drag(find.byType(ListView), const Offset(0, -900));
    await tester.pumpAndSettle();
    await _shot(tester, '3b_steps_confirmed');
  });

  testWidgets('demo native and digia', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      wrapInApp(const DemoScreen(campaign: CampaignCatalog.yearReview)),
    );
    await _precache(tester);
    await tester.pumpAndSettle();
    await _shot(tester, '4_demo_native');

    await tester.tap(find.text('Digia'));
    await tester.pumpAndSettle();
    await _shot(tester, '5_demo_digia');

    await tester.tap(find.text('Native'));
    await tester.pumpAndSettle();
    await tester.tap(
      find
          .descendant(
            of: find.byType(StoryStrip),
            matching: find.byType(GestureDetector),
          )
          .first,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    // Tap the right edge four times to reach the last slide and its button.
    for (var i = 0; i < 4; i++) {
      await tester.tapAt(const Offset(360, 400));
      await tester.pump();
    }
    await _precache(tester);
    await tester.pump(const Duration(milliseconds: 2500));
    await _shot(tester, '6_story_viewer');
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('product, cart and order', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      wrapInApp(const DemoScreen(campaign: CampaignCatalog.yearReview)),
    );
    await _precache(tester);
    await tester.tap(find.text('Aria Headphones'));
    await tester.pumpAndSettle();
    await _shot(tester, '7_product');

    await tester.tap(find.text('Add to cart'));
    await tester.pumpAndSettle(const Duration(seconds: 3));
    await tester.tap(find.byTooltip('Cart, 1 items'));
    await tester.pumpAndSettle();
    await _shot(tester, '8_cart');

    await tester.tap(find.textContaining('Place order'));
    await tester.pumpAndSettle();
    await _shot(tester, '9_order_placed');
  });
}
