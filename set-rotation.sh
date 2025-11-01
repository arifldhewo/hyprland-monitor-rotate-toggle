#!/bin/bash

TOGGLE_FILE="$HOME/.config/hypr/rotation-toggle"

if [ "$(cat "$TOGGLE_FILE")" -eq "2" ]; then
  echo "0" > "$TOGGLE_FILE"
  notify-send "Normal Mode"
else
  echo "2" > "$TOGGLE_FILE"
  notify-send "Reverse Mode"
fi
