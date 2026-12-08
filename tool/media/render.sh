#!/usr/bin/env bash
# Builds the README media in docs/media/ from captures in build/media/.
#
#   tool/media/capture.sh build/media/raw          # screenshots (emulator running, release app installed)
#   tool/media/record.sh  build/media/demo_raw.mp4 # screen recording
#   CHROME=/path/to/chrome-headless-shell tool/media/render.sh
#
# Needs a headless Chromium and ffmpeg.
set -euo pipefail
cd "$(dirname "$0")/../.."
CHROME="${CHROME:-chrome-headless-shell}"
OUT=docs/media
mkdir -p "$OUT/screens"
PAGE="file://$PWD/tool/media/readme_media.html"

shot() { # hash, window size, output, scale
  "$CHROME" --headless --hide-scrollbars --force-device-scale-factor="$4" \
    --allow-file-access-from-files --default-background-color=00000000 \
    --virtual-time-budget=4000 --window-size="$2" --screenshot="$3" "$PAGE#$1" >/dev/null 2>&1
}

# Hero banner at 2x for sharp text on high-density screens.
shot hero 1280,640 "$OUT/hero.png" 2

# Each screenshot in a phone frame: 600 px wide, 14 px bezel, 1344x2992 screen.
for name in 01_splash 02_catalog 04_steps_confirmed 05_native_home 06_native_story \
            07_digia_home 08_digia_story 09_digia_video 10_source_sheet 11_digia_xray 12_native_xray; do
  shot "frame=$name" 600,1301 "$OUT/screens/$name.png" 1
done

# Demo recording as a GIF for the README.
if [ -f build/media/demo_raw.mp4 ]; then
  ffmpeg -v error -y -ss 0.8 -i build/media/demo_raw.mp4 \
    -vf "fps=12,scale=320:-1:flags=lanczos,split[a][b];[a]palettegen=max_colors=160:stats_mode=diff[p];[b][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle" \
    -loop 0 "$OUT/demo.gif"
fi
echo "README media written to $OUT"
