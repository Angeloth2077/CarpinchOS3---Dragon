#!/bin/bash

# Only refresh Spotify if it was playing
STATUS=$(playerctl -p spotify status 2>/dev/null)

if [ "$STATUS" = "Playing" ]; then
  # Force metadata re-emit, cheap ahh method
  playerctl -p spotify pause
  playerctl -p spotify play
fi
