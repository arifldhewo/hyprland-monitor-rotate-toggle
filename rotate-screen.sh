#!/bin/bash

MONITOR="eDP-1"
MODE="preferred"
POSITION="auto"
SCALE="1.2"

# File to store rotation toggle state (0 = off, 1 = on)
FILE="$HOME/.config/hypr/rotation-toggle"

# Ensure toggle file exists, default to enabled (1)
[ -f "$FILE" ] || echo "0" > "$FILE"

VALUE_FILE=$(cat "$FILE")

if [ "$VALUE_FILE" = "0" ]; then
  TRANSFORM=0
elif [ "$VALUE_FILE" = "2" ]; then
  TRANSFORM=2
else
  TRANSFORM=0
fi

hyprctl keyword monitor "$MONITOR,$MODE,$POSITION,$SCALE,transform,$TRANSFORM"
