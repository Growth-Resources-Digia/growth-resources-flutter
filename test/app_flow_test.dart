import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:growth_resources_flutter/campaigns/campaign_catalog.dart';
import 'package:growth_resources_flutter/screens/catalog_screen.dart';
import 'package:growth_resources_flutter/screens/demo_screen.dart';
import 'package:growth_resources_flutter/screens/steps_screen.dart';
import 'package:growth_resources_flutter/store/store_data.dart';
import 'package:growth_resources_flutter/stories/story_strip.dart';
import 'package:growth_resources_flutter/stories/story_viewer.dart';

import 'test_utils.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('catalog lists the year-end story and opens its steps', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(wrapInApp(const CatalogScreen()));

    expect(find.text('Year-end review story'), findsOneWidget);
    await tester.tap(find.text('Year-end review story'));
    await tester.pumpAndSettle();

    expect(find.byType(StepsScreen), findsOneWidget);
  });

  testWidgets('demo stays locked until the steps are confirmed', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      wrapInApp(const StepsScreen(campaign: CampaignCatalog.yearReview)),
    );

    final button = find.widgetWithText(FilledButton, 'Open the demo');
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    await tester.tap(find.text('I have read all the steps'));
    await tester.pump();
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);

    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.byType(DemoScreen), findsOneWidget);
  });

  testWidgets('native story opens, advances and closes', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      wrapInApp(const DemoScreen(campaign: CampaignCatalog.yearReview)),
    );
    await tester.pumpAndSettle();

    final cards = find.descendant(
      of: find.byType(StoryStrip),
      matching: find.byType(GestureDetector),
    );
    await tester.tap(cards.first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(StoryViewer), findsOneWidget);

    // Each slide plays for five seconds; the viewer closes after the last.
    for (var i = 0; i < CampaignCatalog.yearReviewStory.slides.length; i++) {
      await tester.pump(const Duration(seconds: 5));
    }
    await tester.pumpAndSettle();
    expect(find.byType(StoryViewer), findsNothing);
  });

  testWidgets('checkout reaches the order screen with the second trigger', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      wrapInApp(const DemoScreen(campaign: CampaignCatalog.yearReview)),
    );
    await tester.pumpAndSettle();

    final first = StoreData.products.first;
    await tester.tap(find.byTooltip('Add ${first.name} to cart'));
    await tester.pump();
    await tester.tap(find.byTooltip('Cart, 1 items'));
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Place order'));
    await tester.pumpAndSettle();
    expect(find.text('Thanks, your order is in'), findsOneWidget);
    expect(find.text('While you wait'), findsOneWidget);
  });

  test('rupee formatting uses Indian grouping', () {
    expect(formatRupees(129900), '₹1,299');
    expect(formatRupees(48200000), '₹4,82,000');
    expect(formatRupees(9900), '₹99');
  });
}
