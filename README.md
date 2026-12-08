<p align="center">
  <img src="docs/media/hero.png" width="100%"
       alt="Digia x Flutter: the same in-app story campaign in a Flutter demo store, built with native Flutter code and with Digia Engage">
</p>

# In-App Campaigns in Flutter: Native Code vs Digia Engage

This repository is a working Flutter app that builds the same in-app
campaign twice, inside the same demo store:

- **Native:** written by hand in Flutter widgets and shipped in the app binary.
- **Digia:** designed in the Digia Dashboard and rendered by the
  [Digia Engage](https://www.digia.tech/) Flutter SDK, with no app release.

[Digia Engage](https://www.digia.tech/) is an in-app engagement platform for
mobile apps. Product and growth teams design
[in-app stories](https://www.digia.tech/in-app-stories/),
[nudges](https://www.digia.tech/products/nudges),
[tooltips](https://www.digia.tech/in-app-tooltips/),
[surveys](https://www.digia.tech/in-app-surveys/),
[PiP videos](https://www.digia.tech/in-app-pip-video/) and
[gamification](https://www.digia.tech/products/gamification) in the Digia
Dashboard.
The SDK renders them as native Flutter, Android, iOS or React Native UI
using [server-driven UI](https://www.digia.tech/glossary/server-driven-ui/),
not WebViews (games are the one exception and run in a WebView).

Use this repo to:

1. Copy the native code for a campaign into your own Flutter app.
2. Set up Digia Engage and launch the same campaign without shipping code.
3. Compare the two side by side on a real device.

Android and iOS. Flutter 3.35 or later.

## Contents

- [See it in action](#see-it-in-action)
- [Screenshots](#screenshots)
- [Campaigns in this app](#campaigns-in-this-app)
- [Run the demo](#run-the-demo)
- [Use the native code in your app](#use-the-native-code-in-your-app)
- [Set up Digia Engage for your own campaigns](#set-up-digia-engage-for-your-own-campaigns)
- [Native code vs Digia Engage](#native-code-vs-digia-engage)
- [Telling native and Digia apart in the demo](#telling-native-and-digia-apart-in-the-demo)
- [Project structure](#project-structure)
- [FAQ](#faq)
- [Glossary](#glossary)

## See it in action

<p align="center">
  <img src="docs/media/demo.gif" width="320"
       alt="Screen recording of the demo: the steps gate, the native Flutter story, the same story from Digia Engage, the source sheet and X-ray mode">
</p>

The recording follows one run of the demo on an Android emulator: the
campaign catalog, the steps page with its checkbox gate, the native story in
the **Native** tab, the same story served by Digia Engage in the **Digia**
tab, then the source sheet and X-ray outlines. The blue and indigo frames
show which build you are looking at.

## Screenshots

**The app**

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/media/screens/01_splash.png" width="200" alt="Digia x Flutter splash screen"><br><sub>Splash</sub></td>
    <td align="center" width="33%"><img src="docs/media/screens/02_catalog.png" width="200" alt="Campaign library listing the year-end review story campaign"><br><sub>Campaign library</sub></td>
    <td align="center" width="33%"><img src="docs/media/screens/04_steps_confirmed.png" width="200" alt="Steps page with the native and Digia trigger steps and a confirmed checkbox"><br><sub>Steps gate</sub></td>
  </tr>
</table>

**The same campaign, built two ways**

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/media/screens/05_native_home.png" width="190" alt="Native tab: Flutter story strip in the Basket demo store with a blue NATIVE frame"><br><sub>Native: story strip</sub></td>
    <td align="center" width="25%"><img src="docs/media/screens/06_native_story.png" width="190" alt="Native Flutter story viewer showing the 38 orders slide"><br><sub>Native: story viewer</sub></td>
    <td align="center" width="25%"><img src="docs/media/screens/07_digia_home.png" width="190" alt="Digia tab: the same story strip rendered by the Digia Engage SDK with an indigo DIGIA frame"><br><sub>Digia: story strip</sub></td>
    <td align="center" width="25%"><img src="docs/media/screens/08_digia_story.png" width="190" alt="Digia Engage story viewer showing the year in Basket intro slide"><br><sub>Digia: story viewer</sub></td>
  </tr>
</table>

**Video stories and source labels**

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/media/screens/09_digia_video.png" width="190" alt="Video slide playing inside the Digia Engage story viewer"><br><sub>Video slide (Digia)</sub></td>
    <td align="center" width="25%"><img src="docs/media/screens/10_source_sheet.png" width="190" alt="Source sheet listing the Digia campaigns, their keys, trigger screens and slots"><br><sub>Source sheet</sub></td>
    <td align="center" width="25%"><img src="docs/media/screens/11_digia_xray.png" width="190" alt="X-ray mode outlining the DigiaSlot home_stories placement in indigo"><br><sub>X-ray: Digia slot</sub></td>
    <td align="center" width="25%"><img src="docs/media/screens/12_native_xray.png" width="190" alt="X-ray mode outlining the native StoryStrip widget in blue"><br><sub>X-ray: native widget</sub></td>
  </tr>
</table>

## Campaigns in this app

| Campaign | Digia experience type | Triggers in the demo store |
| --- | --- | --- |
| Year-end review story | Inline, [in-app story](https://www.digia.tech/glossary/in-app-story/) (5 image slides and 1 video slide, with a coupon button) | Store home, Order placed |

### More campaigns are on the way

This repo will keep growing. Each new campaign ships in two forms, and you
are free to use either one in your own app:

- **Native Flutter code** you can copy, following the same pattern as the
  story in [Use the native code in your app](#use-the-native-code-in-your-app).
- **A Digia Engage version** you can recreate in the Digia Dashboard, with
  the trigger, slot or anchor keys and steps listed for it.

Planned campaign types:

| Campaign type | Example use | Digia Engage page |
| --- | --- | --- |
| Bottom-sheet nudge | Offer or announcement on add-to-cart | [In-app bottom sheets](https://www.digia.tech/in-app-bottom-sheets/) |
| Tooltip guide | Onboarding tour of search, cart and checkout | [In-app tooltips](https://www.digia.tech/in-app-tooltips/) |
| Spotlight | Highlight one new feature | [Mobile app spotlights](https://www.digia.tech/mobile-app-spotlights/) |
| Survey and NPS | Feedback after an order | [In-app surveys](https://www.digia.tech/in-app-surveys/) |
| PiP video | Product video that floats over the store | [In-app PiP video](https://www.digia.tech/in-app-pip-video/) |
| Scratch card | Reward after checkout | [In-app scratch cards](https://www.digia.tech/in-app-scratch-cards/) |
| Spin the wheel | Daily reward game | [Spin the wheel SDK](https://www.digia.tech/spin-the-wheel-sdk/) |

Each one is added to `lib/campaigns/campaign_catalog.dart` and appears in the
demo's campaign catalog with its own steps page. Watch or star this
repository to see new campaigns as they land.

## Run the demo

1. Copy the key file. `config/digia.json` is git-ignored, so your key never
   reaches the repo.

   ```bash
   cp config/digia.example.json config/digia.json
   ```

2. Put your Digia access key in `config/digia.json`. You find it in the
   Digia Dashboard under **Settings → App Settings**.

3. Run the app with the key:

   ```bash
   flutter run --dart-define-from-file=config/digia.json
   ```

The app opens on a campaign catalog. Pick a campaign, read the steps, tick
**I have read all the steps**, then switch between the **Native** and
**Digia** tabs. Without a key the app still runs, and the Digia tab shows a
notice instead of the campaign.

## Use the native code in your app

Every native campaign follows the same four-part pattern. You can copy any
of them into your own Flutter app.

| Part | What it is | In this repo |
| --- | --- | --- |
| Content model | Plain Dart classes for what the campaign shows | `lib/stories/story.dart` |
| Surface | The widget that renders it (a strip, a sheet, a tooltip) | `lib/stories/story_strip.dart`, `lib/stories/story_viewer.dart` |
| Trigger | Where in your app it appears and when | `lib/store/campaign_layer.dart`, `lib/store/pages/` |
| Assets | Images, video and fonts it needs | `assets/stories/` |

### Example: add the in-app story to your app

1. **Copy the files.** Copy `lib/stories/` into your app, and the images and
   video you want to show into your assets folder.

2. **Add the video dependency** (only needed for video slides):

   ```bash
   flutter pub add video_player
   ```

3. **Declare the assets** in `pubspec.yaml`:

   ```yaml
   flutter:
     assets:
       - assets/stories/
   ```

4. **Describe the story.** Image slides show for `duration`; video slides
   play for the video's own length and use `asset` as the poster.

   ```dart
   const yearInReview = Story(
     id: 'year_review_2026',
     slides: [
       StorySlide(
         asset: 'assets/stories/year_review_1.png',
         semanticLabel: 'Your year in review',
       ),
       StorySlide(
         asset: 'assets/stories/year_review_video_poster.jpg',
         video: 'assets/stories/year_review_video.mp4',
         semanticLabel: 'Animated recap of the year',
       ),
     ],
     cta: StoryCta(label: 'Copy HELLO2027', couponCode: 'HELLO2027'),
   );
   ```

5. **Place the strip** where the story should appear. That placement is the
   trigger: the story shows whenever the screen does.

   ```dart
   ListView(
     children: [
       const SearchBar(),
       StoryStrip(story: yearInReview),
       const ProductGrid(),
     ],
   )
   ```

The strip scales from a 360 px design frame to the screen width. The viewer
handles tap to move, hold to pause, swipe down to close and video playback.

**What the native route costs.** The campaign ships in the app binary.
Changing a slide, the copy, the trigger or who sees it means editing code,
building, and waiting for a store release. Targeting, frequency caps,
scheduling and analytics are yours to build.

## Set up Digia Engage for your own campaigns

Digia Engage moves the campaign out of your code. You integrate the SDK
once; after that, campaigns are created and changed in the Digia Dashboard.
This repo uses **Digia as the CEP**: each campaign carries its own trigger,
so no CleverTap, MoEngage or WebEngage account is needed. If you already use
one of those, see the
[CleverTap](https://www.digia.tech/integrations/clevertap),
[MoEngage](https://www.digia.tech/integrations/moengage) or
[WebEngage](https://www.digia.tech/integrations/webengage) integration.

### 1. Create a project in the Digia Dashboard

- Create a project for your app and set **CEP integration** to **Digia**
  (Settings → App Settings).
- Copy the project's **access key** from the same page.

### 2. Install and initialize the SDK

```bash
flutter pub add digia_engage
```

```dart
import 'package:digia_engage/digia_engage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Digia.initialize(
    DigiaConfig(apiKey: const String.fromEnvironment('DIGIA_ACCESS_KEY')),
  );
  runApp(const MyApp());
}
```

Pass the key at build time (`--dart-define-from-file`) instead of committing
it. See `lib/digia/digia_service.dart` for the version this repo ships.

### 3. Mount the host and report screens

`DigiaHost` renders overlays: nudges, bottom sheets, dialogs, tooltips,
spotlights, surveys, PiP video and story viewers. Mount it once.

```dart
final navigatorKey = GlobalKey<NavigatorState>();

MaterialApp(
  navigatorKey: navigatorKey,
  navigatorObservers: [DigiaNavigatorObserver()],
  builder: (context, child) =>
      DigiaHost(navigatorKey: navigatorKey, child: child!),
  home: const HomeScreen(),
);
```

Screen-triggered campaigns match the names your app reports.
`DigiaNavigatorObserver` reports route names for you, or call
`Digia.setCurrentScreen('home')` yourself. This repo reports `digia_home`,
`digia_cart` and so on from its own navigator. More patterns are in
[Reporting the Current Screen](https://www.digia.tech/docs/developer/reference/screen-tracking).

### 4. Add slots and anchors where campaigns can appear

```dart
// Inline content (stories, banners, carousels) renders here.
const DigiaSlot('home_stories');

// Guides (tooltips and spotlights) point at this widget.
DigiaAnchor(anchorKey: 'buy_now_button', child: BuyNowButton());
```

Share the slot and anchor keys with whoever builds campaigns. Keys are
case-sensitive and must match the Digia Dashboard exactly. See
[Managing Inline Content](https://www.digia.tech/docs/developer/reference/inline-content).

### 5. Build the campaign in the Digia Dashboard

1. Create a campaign and choose its type, for example **Inline → Story**.
2. **Targeting:** pick who sees it, then add a trigger: app open, app
   foreground, screen view, event or anchor visible.
3. **Build:** design it on the canvas and set the slot or anchor key.
   Story media is set by URL, so host images and video somewhere public.
   Serve video as `video/mp4` with range requests; this repo uses
   jsDelivr in front of a public GitHub repository.
4. **Delivery:** set the schedule, priority and
   [frequency cap](https://www.digia.tech/glossary/frequency-capping/).
5. **Activate.** Only active campaigns reach the SDK. The app picks up new
   and edited campaigns on its next launch.

### 6. Test on a device

Open `digia-engage://_digia/debug-settings` on a debug build to reach the
SDK's debug screen, sync your screens, slots and anchors, and connect the
device for [live testing](https://www.digia.tech/docs/user/live-testing). On
iOS, add the `digia-engage` URL scheme to `Info.plist` first; this repo
already does. Run with `logLevel: DigiaLogLevel.verbose` and the log shows
each campaign that is fetched, fired and displayed.

Button behaviour (deep links, open URL, copy, share, custom key-value) is
covered in [Campaign Actions](https://www.digia.tech/docs/developer/reference/campaign-actions).
The full developer guide is in the
[Digia Engage documentation](https://www.digia.tech/docs/).

## Native code vs Digia Engage

| | Native code | Digia Engage |
| --- | --- | --- |
| Where the campaign is built | Dart code in your repo | The Digia Dashboard |
| Changing copy, images or layout | Code change, build, store release | Edit and save; live on next app launch |
| Who can change it | App developers | Product, growth and marketing teams |
| Rendering | Your Flutter widgets | Native Flutter widgets, drawn by the SDK |
| Targeting, triggers, frequency caps, scheduling | You build them | Set per campaign in the Digia Dashboard |
| Analytics (views, clicks, completion) | You build them | Recorded by the SDK and shown per campaign |
| One-time app work | Each campaign | SDK setup, slots and anchors, once |

Digia calls launching or changing a campaign without an app update a
[zero-release campaign](https://www.digia.tech/glossary/zero-release-campaign/).

## Telling native and Digia apart in the demo

The two tabs look the same on purpose. One mechanism labels the source for
every campaign type:

- **Each demo tab owns its source.** The Native tab runs only Flutter code.
  The Digia tab runs only Digia Dashboard campaigns, because Digia campaigns
  here trigger on `digia_*` screen names.
- **`SourceLayer`** (`lib/source/`) sits above `DigiaHost` in
  `MaterialApp.builder`, so no overlay covers it, including Digia's own. It
  draws a coloured frame and a draggable side tab: blue **NATIVE** or
  indigo **DIGIA**.
- **Tap the side tab** for a sheet that names the source, lists the files or
  Digia campaigns behind it, and turns on **X-ray**.
- **X-ray** outlines every surface wrapped in `SourceOutline` and labels what
  built it. When you add a campaign type, wrap the surfaces the app places
  (slots, anchors, native overlays). Overlays that Digia draws need nothing
  extra.

## Project structure

| Path | What it holds |
| --- | --- |
| `lib/screens/` | Splash, campaign catalog, steps page (checkbox gate), two-tab demo |
| `lib/campaigns/campaign_catalog.dart` | Every campaign, its triggers and its steps |
| `lib/store/` | The demo store "Basket", shared by both tabs |
| `lib/store/campaign_layer.dart` | The only code that differs between the tabs |
| `lib/stories/` | Native story strip and viewer |
| `lib/digia/digia_service.dart` | Digia SDK start-up and screen reporting |
| `lib/source/` | Source frame, side tab, details sheet and X-ray |
| `tool/design/` | HTML sources for the story slides and app icon |

### Digia campaigns used by the demo

| Campaign in the Digia Dashboard | Trigger | Slot |
| --- | --- | --- |
| Year-end review story (home) | Screen view `digia_home` | `home_stories` |
| Year-end review story (order placed) | Screen view `digia_order_placed` | `order_stories` |

Story media for these campaigns is hosted in
[growth-resources-assets](https://github.com/Growth-Resources-Digia/growth-resources-assets).
The same files are bundled under `assets/stories/`, so both tabs show the
same content.

### Regenerate assets and screenshots

```bash
CHROME=/path/to/chrome-headless-shell tool/design/render.sh
dart run flutter_launcher_icons
dart run flutter_native_splash:create
flutter test tool/screenshots/screens_test.dart --update-goldens
```

The README media in `docs/media/` comes from a release build running on an
Android emulator (Pixel 8 Pro). With the emulator running and the release
APK installed:

```bash
tool/media/capture.sh build/media/raw
tool/media/record.sh build/media/demo_raw.mp4
CHROME=/path/to/chrome-headless-shell tool/media/render.sh
```

`capture.sh` and `record.sh` tap through the app with `adb` at Pixel 8 Pro
coordinates. `render.sh` frames the screenshots, draws the hero banner from
`tool/media/readme_media.html`, and turns the recording into `demo.gif`. `docs/media/hero.png` is 1280x640, so it also works as the
repository's social preview image.

### Tests

```bash
flutter analyze
flutter test
```

## FAQ

**Does Digia Engage render campaigns in a WebView?**
No. The SDK draws stories, nudges, tooltips, surveys and PiP video with
native Flutter widgets, so they match the rest of the app and work with its
fonts and theme. Games are the exception and run in a WebView.

**Do I need CleverTap, MoEngage or WebEngage to use Digia Engage?**
No. With Digia as the CEP, each campaign carries its own trigger, as in this
repo. If your team already uses a CEP for segments and journeys, Digia can
render the campaigns that CEP triggers instead.

**How fast does a change in the Digia Dashboard reach users?**
The SDK fetches active campaigns when the app starts, so an edit appears on
the next launch. No build or store review is involved.

**Can I mix native and Digia campaigns in one app?**
Yes. This demo does exactly that. Keep Digia campaigns on screens that report
names Digia targets, and your own campaigns everywhere else.

**Which campaign types can Digia Engage run?**
[In-app stories](https://www.digia.tech/in-app-stories/),
[bottom sheets](https://www.digia.tech/in-app-bottom-sheets/) and other
[nudges](https://www.digia.tech/products/nudges),
[tooltips](https://www.digia.tech/in-app-tooltips/) and
[spotlights](https://www.digia.tech/mobile-app-spotlights/),
[surveys and NPS](https://www.digia.tech/products/surveys), inline
[widgets](https://www.digia.tech/products/widgets),
[PiP video](https://www.digia.tech/in-app-pip-video/),
[scratch cards](https://www.digia.tech/in-app-scratch-cards/) and
[spin the wheel](https://www.digia.tech/spin-the-wheel-sdk/). The full list
is in the [capabilities hub](https://www.digia.tech/capabilities/).

## Glossary

- **[In-app story](https://www.digia.tech/glossary/in-app-story/):** a row of
  tappable cards that opens full-screen slides, like social stories, inside
  your own app.
- **[In-app nudge](https://www.digia.tech/glossary/in-app-nudge/):** a bottom
  sheet, dialog or banner that prompts an action.
- **[In-app tooltip](https://www.digia.tech/glossary/in-app-tooltip/):** a
  small callout attached to a UI element, often chained into a guided tour.
- **[PiP video](https://www.digia.tech/glossary/pip-video/):** a small video
  window that floats over the app.
- **[Customer engagement platform (CEP)](https://www.digia.tech/glossary/customer-engagement-platform/):**
  the tool that decides who sees a campaign and when.
- **[Server-driven UI](https://www.digia.tech/glossary/server-driven-ui/):**
  UI described by data from a server and rendered natively by the app.
- **[Zero-release campaign](https://www.digia.tech/glossary/zero-release-campaign/):**
  a campaign launched or changed without an app update.

## Learn more

- [Digia Engage documentation](https://www.digia.tech/docs/) and
  [core concepts](https://www.digia.tech/docs/core-concepts)
- [Customer success stories](https://www.digia.tech/success-stories/)
- [Digia blog](https://www.digia.tech/blog/)
- [Book a Digia Engage demo](https://www.digia.tech/book-a-demo/)
