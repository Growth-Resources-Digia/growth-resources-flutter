#!/usr/bin/env bash
# Records the main demo flow on the emulator to $1 (mp4).
set -euo pipefail
OUT="$1"
a() { ~/Library/Android/sdk/platform-tools/adb -s emulator-5554 "$@"; }
pkg=tech.digia.growth_resources_flutter

a shell am force-stop $pkg
a shell rm -f /sdcard/demo.mp4
# Half resolution keeps the file small; 40 s is enough for the flow below.
a shell screenrecord --size 672x1496 --bit-rate 6000000 --time-limit 40 /sdcard/demo.mp4 &
REC=$!
sleep 1

a shell am start -n $pkg/.MainActivity >/dev/null
sleep 4.5                                   # splash -> catalog
a shell input tap 672 1370; sleep 2         # open campaign -> steps
a shell input swipe 672 2000 672 900 500; sleep 1
a shell input tap 400 2615; sleep 1         # tick the checkbox
a shell input tap 672 2805; sleep 2.5       # open the demo (Native tab)
a shell input tap 230 1300; sleep 2.5       # open native story
a shell input tap 1100 1500; sleep 2        # next slide
a shell input tap 1100 1500; sleep 2        # next slide
a shell input keyevent KEYCODE_BACK; sleep 1.5
a shell input tap 968 412; sleep 3          # Digia tab
a shell input tap 230 1300; sleep 2.5       # open Digia story
a shell input tap 1100 1500; sleep 2        # next slide
a shell input tap 1235 360; sleep 1.5       # close
a shell input tap 40 1775; sleep 2          # source sheet
a shell input tap 1200 2725; sleep 1        # X-ray on
a shell input keyevent KEYCODE_BACK; sleep 2
a shell input tap 376 412; sleep 2.5        # back to Native, X-ray on

wait $REC || true
sleep 1
a pull /sdcard/demo.mp4 "$OUT" >/dev/null
echo "recorded $OUT"
