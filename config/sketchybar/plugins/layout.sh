#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

# Auto-close popup when cursor leaves the menu
if [ "$SENDER" = "mouse.exited.global" ]; then
  /opt/homebrew/bin/sketchybar --set "$NAME" popup.drawing=off
  exit 0
fi

# Query AeroSpace focused window & workspace mode
LAYOUT=$(/opt/homebrew/bin/aerospace list-windows --focused --format '%{window-parent-container-layout}' 2>/dev/null)

case "$LAYOUT" in
  floating)
    ICON="󰖲"
    LABEL="Float"
    COLOR="$AMBER"
    ;;
  h_accordion|v_accordion)
    ICON="󰓩"
    LABEL="Accordion"
    COLOR="$ACCENT"
    ;;
  h_tiles|v_tiles)
    ICON="󰙀"
    LABEL="Tiled"
    COLOR="$ACCENT"
    ;;
  *)
    ICON="󰙀"
    LABEL="Tiled"
    COLOR="$TEXT_SECONDARY"
    ;;
esac

/opt/homebrew/bin/sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="$LABEL"
