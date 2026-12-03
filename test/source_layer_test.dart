import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:growth_resources_flutter/campaigns/campaign_catalog.dart';
import 'package:growth_resources_flutter/screens/demo_screen.dart';
import 'package:growth_resources_flutter/source/campaign_source.dart';
import 'package:growth_resources_flutter/source/source_layer.dart';
import 'package:growth_resources_flutter/theme/app_theme.dart';

import 'test_utils.dart';

/// The app shell as built in ShowcaseApp: the source layer above the
/// navigator.
Widget _shell(Widget home) {
  final navigatorKey = GlobalKey<NavigatorState>();
  return MaterialApp(
    theme: AppTheme.light(),
    navigatorKey: navigatorKey,
    builder: (context, child) => Stack(
      fit: StackFit.expand,
      children: [
        child!,
        SourceLayer(navigatorKey: navigatorKey),
      ],
    ),
    home: home,
  );
}

void main() {
  setUpAll(loadAppFonts);
  tearDown(SourceController.instance.hide);

  testWidgets('the side tab follows the selected demo tab', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      _shell(const DemoScreen(campaign: CampaignCatalog.yearReview)),
    );
    await tester.pumpAndSettle();
    expect(SourceController.instance.source, CampaignSource.native);
    expect(find.text('NATIVE'), findsOneWidget);

    await tester.tap(find.text('Digia'));
    await tester.pumpAndSettle();
    expect(SourceController.instance.source, CampaignSource.digia);
    expect(find.text('DIGIA'), findsOneWidget);
  });

  testWidgets('the side tab opens the source sheet and X-ray labels surfaces', (
    tester,
  ) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      _shell(const DemoScreen(campaign: CampaignCatalog.yearReview)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('NATIVE'));
    await tester.pumpAndSettle();
    expect(find.text('Flutter code'), findsOneWidget);
    expect(find.text('Built from'), findsOneWidget);
    // The tab steps aside so it doesn't cover the sheet.
    expect(find.text('NATIVE'), findsNothing);

    await tester.tap(find.text('X-ray'));
    await tester.pumpAndSettle();
    expect(SourceController.instance.xray, isTrue);
    expect(
      find.text('StoryStrip · lib/stories/story_strip.dart'),
      findsOneWidget,
    );
  });

  testWidgets('leaving the demo hides the source layer', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(
      _shell(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        const DemoScreen(campaign: CampaignCatalog.yearReview),
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('NATIVE'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to campaigns'));
    await tester.pumpAndSettle();
    expect(SourceController.instance.source, isNull);
    expect(find.text('NATIVE'), findsNothing);
  });
}
