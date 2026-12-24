#!/bin/sh
# PIXODO desktop launcher for Linux - opens the app in a Chromium browser's app mode
DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
URL="file://$DIR/index.html"
for b in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge brave-browser; do
  if command -v "$b" >/dev/null 2>&1; then
    exec "$b" --app="$URL" --window-size=820,1100
  fi
done
echo "No Chromium-based browser found. Open $URL in a browser."
