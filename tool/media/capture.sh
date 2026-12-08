#!/usr/bin/env bash
# Walks the release app on the emulator and saves raw screenshots.
# Coordinates are for a 1344x2992 Pixel 8 Pro.
set -euo pipefail
OUT="$1"
mkdir -p "$OUT"
a() { ~/Library/Android/sdk/platform-tools/adb -s emulator-5554 "$@"; }
shot() { a exec-out screencap -p > "$OUT/$1.png"; echo "saved $1"; }
pkg=tech.digia.growth_resources_flutter

a shell am force-stop $pkg
a shell am start -n $pkg/.MainActivity >/dev/null
sleep 1.6; shot 01_splash
sleep 3;   shot 02_catalog

a shell input tap 672 1370; sleep 2; shot 03_steps
a shell input tap 400 2615; sleep 1; shot 04_steps_confirmed
a shell input tap 672 2805; sleep 3; shot 05_native_home

# Native story: open card 2 ("38 orders")
a shell input tap 650 1300; sleep 2.5; shot 06_native_story
a shell input keyevent KEYCODE_BACK; sleep 1.5

# Digia tab
a shell input tap 968 412; sleep 4; shot 07_digia_home
a shell input tap 230 1300; sleep 2.5; shot 08_digia_story
a shell input tap 1235 360; sleep 1.5

# Video card in the Digia strip
a shell input swipe 1200 1300 100 1300 400; sleep 2
a shell input tap 652 1297; sleep 2.2; shot 09_digia_video
a shell input tap 1235 360; sleep 1.5
a shell input swipe 100 1300 1200 1300 400; sleep 1

# Source sheet and X-ray
a shell input tap 40 1775; sleep 2; shot 10_source_sheet
a shell input tap 1200 2725; sleep 1
a shell input keyevent KEYCODE_BACK; sleep 1.5; shot 11_digia_xray
a shell input tap 376 412; sleep 2; shot 12_native_xray
