#!/bin/bash

IMAGE="/tmp/cover.jpeg"
CSS_FILE="$HOME/.config/waybar/colors.css"
CACHE="$HOME/.config/waybar/.last_color"

[ ! -f "$IMAGE" ] && exit 0

HEX=$(magick "$IMAGE" \
  -colorspace HSL \
  -channel S -evaluate multiply 1.50 \
  -channel L -evaluate multiply 2.00 \
  -colorspace sRGB \
  -colors 1 \
  -format "%[hex:p{0,0}]" info:)

[ -z "$HEX" ] && exit 0

# Exit if color did not change
[ -f "$CACHE" ] && [ "$HEX" = "$(cat "$CACHE")" ] && exit 0

echo "$HEX" >"$CACHE"

cat >"$CSS_FILE" <<EOF
@define-color spotify-accent #$HEX;
EOF

~/.config/waybar/reload.sh
