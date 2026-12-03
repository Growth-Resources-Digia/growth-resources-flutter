import 'package:flutter/material.dart';

import '../stories/story.dart';
import 'campaign.dart';

/// Every campaign the app can demo. Add a campaign by adding an entry here.
abstract final class CampaignCatalog {
  static const yearReviewStory = Story(
    id: 'year_review_2026',
    slides: [
      StorySlide(
        asset: 'assets/stories/year_review_1.png',
        semanticLabel:
            'Your year in Basket. Six cards on what you bought, '
            'what you saved, and a gift for 2027.',
      ),
      StorySlide(
        asset: 'assets/stories/year_review_2.png',
        semanticLabel:
            '38 orders this year, about one every nine days. '
            'March was the busiest month, with seven.',
      ),
      StorySlide(
        asset: 'assets/stories/year_review_3.png',
        semanticLabel: 'Top category: Audio, 12 of 38 orders.',
      ),
      StorySlide(
        asset: 'assets/stories/year_review_4.png',
        semanticLabel: '4,820 rupees saved with coupons and sales.',
      ),
      StorySlide(
        asset: 'assets/stories/year_review_video_poster.jpg',
        video: 'assets/stories/year_review_video.mp4',
        semanticLabel:
            'Animated recap: 2026, your year in review. You showed up 189 '
            'days. Your top habit was Night Owl. You finished in the top 3%.',
      ),
      StorySlide(
        asset: 'assets/stories/year_review_5.png',
        semanticLabel:
            '20% off your first order of 2027 with code '
            'HELLO2027, valid until 15 January.',
      ),
    ],
    cta: StoryCta(label: 'Copy HELLO2027', couponCode: 'HELLO2027'),
  );

  static const yearReview = Campaign(
    id: 'year_review_story',
    title: 'Year-end review story',
    kind: 'Inline · Story',
    summary:
        'A six-card recap of the shopper\'s year, shown as a story '
        'strip inside the store. The last card hands out a 2027 coupon.',
    story: yearReviewStory,
    triggers: [
      CampaignTrigger(
        label: 'Store home',
        icon: Icons.storefront_outlined,
        nativeScreen: 'Home',
        digiaScreen: 'digia_home',
        digiaSlot: 'home_stories',
        digiaCampaign: 'Year-end review story (home)',
        digiaCampaignKey: 'year_end_review_story_home',
      ),
      CampaignTrigger(
        label: 'Order placed',
        icon: Icons.receipt_long_outlined,
        nativeScreen: 'Order confirmation',
        digiaScreen: 'digia_order_placed',
        digiaSlot: 'order_stories',
        digiaCampaign: 'Year-end review story (order placed)',
        digiaCampaignKey: 'year_end_review_story_home_copy',
      ),
    ],
    nativeFiles: [
      'lib/stories/story_strip.dart',
      'lib/stories/story_viewer.dart',
      'lib/campaigns/campaign_catalog.dart',
      'assets/stories/',
    ],
    nativeSteps: [
      'Open the Native tab. This story is written in Flutter and ships '
          'inside the app.',
      'On the store home, the story strip sits under the search bar. Tap '
          'any card to open the year-end review.',
      'Tap the right side to go forward and the left side to go back. '
          'Press and hold to pause. Swipe down to close.',
      'On the last card, tap Copy HELLO2027. The code goes to your '
          'clipboard.',
      'Add any product to the cart and check out. The order confirmation '
          'shows the story strip again, from the second trigger.',
    ],
    digiaSteps: [
      'Open the Digia tab. The store is the same, but the story comes from '
          'the Digia Engage dashboard instead of app code.',
      'The home screen reports `digia_home` to Digia. The campaign\'s On '
          'screen trigger matches it and fills the `home_stories` slot. The '
          'first load needs a network connection.',
      'The gestures match the native tab: tap to move, hold to pause, swipe '
          'down to close.',
      'The last card\'s Copy HELLO2027 button uses Digia\'s built-in Copy to '
          'clipboard action. No app code handles it.',
      'Check out to report `digia_order_placed`. A second campaign fills '
          'the `order_stories` slot on the confirmation screen.',
      'Change a slide in the dashboard and reopen the app. The Digia tab '
          'shows the change without a new build.',
    ],
  );

  static const all = [yearReview];
}
