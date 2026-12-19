#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

if [ "$SENDER" = "mouse.entered" ]; then
  /opt/homebrew/bin/sketchybar --animate tanh 8 --set "$NAME" \
    background.height=26 \
    background.color="$HOVER_BG" \
    background.border_width=1 \
    background.border_color="$HOVER_BORDER" \
    background.shadow.drawing=off \
    icon.color="$ACCENT" \
    label.color="$TEXT_PRIMARY"
elif [ "$SENDER" = "mouse.exited" ]; then
  /opt/homebrew/bin/sketchybar --animate tanh 10 --set "$NAME" \
    background.height=24 \
    background.color="$PILL_BG" \
    background.border_width=1 \
    background.border_color="$PILL_BORDER" \
    background.shadow.drawing=off \
    icon.color="$TEXT_SECONDARY" \
    label.color="$TEXT_SECONDARY"
fi
