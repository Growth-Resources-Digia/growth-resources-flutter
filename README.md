# growth-resources-flutter

A Digia x Flutter showcase. Each campaign runs twice inside the same demo
store: once written in Flutter, once built in the
[Digia Engage dashboard](https://engage.digia.tech) and drawn by the
[`digia_engage`](https://pub.dev/packages/digia_engage) SDK.

Android and iOS only.

## Run it

1. Copy the key file and add your Digia access key (Settings → App
   Settings in the dashboard). `config/digia.json` is git-ignored.

   ```bash
   cp config/digia.example.json config/digia.json
   ```

2. Run with the key:

   ```bash
   flutter run --dart-define-from-file=config/digia.json
   ```

Without a key the app still runs. The Digia tab then shows a notice instead
of the campaign.

## How the app is laid out

| Path | What it holds |
| --- | --- |
| `lib/screens/` | Splash, campaign catalog, steps page (checkbox gate), two-tab demo |
| `lib/campaigns/campaign_catalog.dart` | Every campaign, its triggers and its steps. Add a campaign here |
| `lib/store/` | The demo store "Basket", shared by both tabs |
| `lib/store/campaign_layer.dart` | The only code that differs between the tabs |
| `lib/stories/` | The native story strip and viewer |
| `lib/digia/digia_service.dart` | SDK start-up and screen reporting |
| `tool/design/` | HTML sources for the story slides and app icon |

## Telling native and Digia apart

One mechanism covers every campaign type (stories, nudges, tooltips, PIP,
games):

- **Each demo tab owns its source.** The native tab only runs Flutter code;
  the Digia tab only runs dashboard campaigns.
- **`SourceLayer`** (`lib/source/`) sits above `DigiaHost` in
  `MaterialApp.builder`, so nothing covers it, including Digia's own
  overlays. It draws a coloured frame and a draggable side tab
  (blue "NATIVE" or indigo "DIGIA").
- **Tap the side tab** for a sheet that explains the source, lists the files
  or dashboard campaigns behind it, and turns on **X-ray**.
- **X-ray** outlines surfaces wrapped in `SourceOutline`. Wrap every surface
  the app places (slots, anchors, native overlays) when adding a campaign
  type. Overlays Digia draws by itself need nothing extra.

## How the Digia tab is wired

The Digia Engage project uses **Digia** as its CEP, so each campaign carries
its own trigger and no CEP plugin is needed.

- The Digia tab reports `digia_home`, `digia_product`, `digia_cart` and
  `digia_order_placed` with `Digia.setCurrentScreen`. The native tab reports
  `native_*` names, which no campaign targets.
- `DigiaSlot('home_stories')` and `DigiaSlot('order_stories')` hold the
  inline story campaigns.

| Campaign (dashboard) | Trigger | Slot |
| --- | --- | --- |
| Year-end review story (home) | Screen view `digia_home` | `home_stories` |
| Year-end review story (order placed) | Screen view `digia_order_placed` | `order_stories` |

The story slides are hosted in
[growth-resources-assets](https://github.com/Growth-Resources-Digia/growth-resources-assets)
and bundled here under `assets/stories/`, so both tabs show the same images.

## Regenerate assets

```bash
CHROME=/path/to/chrome-headless-shell tool/design/render.sh
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

Screen renders for design review:

```bash
flutter test tool/screenshots/screens_test.dart --update-goldens
```
