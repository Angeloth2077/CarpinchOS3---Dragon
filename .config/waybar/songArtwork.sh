#!/bin/bash

CACHE="/tmp/cover.jpeg"
URL_FILE="/tmp/cover.url"

album_art=$(playerctl -p spotify metadata mpris:artUrl 2>/dev/null)

[ -z "$album_art" ] && exit 0

# Only download if URL changed
if [ ! -f "$URL_FILE" ] || [ "$album_art" != "$(cat "$URL_FILE")" ]; then
  echo "$album_art" >"$URL_FILE"
  curl -s "$album_art" --output "$CACHE"
fi

echo "$CACHE"
