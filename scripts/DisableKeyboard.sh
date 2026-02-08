#!/bin/bash

# 1. Get the device name from 'hyprctl devices'
# usually "at-translated-set-2-keyboard" for laptops
INTERNAL_KEYBOARD="at-translated-set-2-keyboard"

CACHE_FILE="$HOME/.cache/laptop-keyboard-disabled"

if [ -f "$CACHE_FILE" ]; then
  # Re-enable
  rm "$CACHE_FILE"
  sh -c "hyprctl keyword "device:$INTERNAL_KEYBOARD:enabled" 1"
  notify-send "Keyboard Enabled" "Laptop keyboard is back online"
else
  # Disable
  touch "$CACHE_FILE"
  sh -c "hyprctl keyword "device:$INTERNAL_KEYBOARD:enabled" 0"
  notify-send "Keyboard Disabled" "Laptop keyboard is offline"
fi
