#!/usr/bin/env bash
# Renders the HTML design sources in this folder to PNG assets.
# Needs a headless Chromium. Set CHROME to its path if it is not on PATH.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-chrome-headless-shell}"
shot() { "$CHROME" --headless --hide-scrollbars --force-device-scale-factor=1 \
  --allow-file-access-from-files --virtual-time-budget=3000 \
  --window-size="$2" --screenshot="$3" "file://$PWD/$1" >/dev/null 2>&1; }
for i in 1 2 3 4 5; do shot "story_slides.html#s$i" 1080,1920 "../../assets/stories/year_review_$i.png"; done
shot app_icon.html 1024,1024 ../../assets/brand/app_icon.png
echo "Rendered story slides and app icon."
