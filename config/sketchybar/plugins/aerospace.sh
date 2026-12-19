#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

TARGET="$1"
CACHE_FILE="/tmp/sketchybar_focused_ws"

# Map workspace ID to semantic name
ws_name() {
  case "$1" in
    1) echo "Code" ;;
    2) echo "Web" ;;
    3) echo "AI" ;;
    4) echo "Comms" ;;
    5) echo "Docs" ;;
    *) echo "$1" ;;
  esac
}

# Handle mouse clicks directly:
# - Left-click: switch to this workspace
# - Right-click (or Shift+click): move currently focused window into this workspace!
if [ "$SENDER" = "mouse.clicked" ]; then
  if [ "$BUTTON" = "right" ] || [ "$MODIFIER" = "shift" ]; then
    /opt/homebrew/bin/aerospace move-node-to-workspace "$TARGET"
    /opt/homebrew/bin/aerospace workspace "$TARGET"
  else
    /opt/homebrew/bin/aerospace workspace "$TARGET"
  fi
  FOCUSED=$(/opt/homebrew/bin/aerospace list-workspaces --focused 2>/dev/null)
  printf '%s' "$FOCUSED" > "$CACHE_FILE"
  /opt/homebrew/bin/sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE="$FOCUSED"
  exit 0
fi

# Only update cache on workspace change or if cache missing — zero subprocess lag on hover!
if [ "$SENDER" = "aerospace_workspace_change" ] && [ -n "$FOCUSED_WORKSPACE" ]; then
  FOCUSED="$FOCUSED_WORKSPACE"
  printf '%s' "$FOCUSED" > "$CACHE_FILE"
elif [ -r "$CACHE_FILE" ]; then
  read -r FOCUSED < "$CACHE_FILE"
else
  FOCUSED=$(/opt/homebrew/bin/aerospace list-workspaces --focused 2>/dev/null)
  printf '%s' "$FOCUSED" > "$CACHE_FILE"
fi

# Workspace switch or periodic/app refresh: update highlight + live window count badge
if [ "$SENDER" = "aerospace_workspace_change" ] || [ "$SENDER" = "forced" ] || [ "$SENDER" = "front_app_switched" ] || [ "$SENDER" = "routine" ]; then
  COUNT=$(/opt/homebrew/bin/aerospace list-windows --workspace "$TARGET" --count 2>/dev/null)
  BASE_LABEL="$TARGET · $(ws_name "$TARGET")"
  if [ -n "$COUNT" ] && [ "$COUNT" -gt 0 ] 2>/dev/null; then
    DISPLAY_LABEL="$BASE_LABEL  $COUNT"
  else
    DISPLAY_LABEL="$BASE_LABEL"
  fi

  if [ "$TARGET" = "$FOCUSED" ]; then
    /opt/homebrew/bin/sketchybar --animate tanh 12 --set "$NAME" \
      label="$DISPLAY_LABEL" \
      background.height=26 \
      background.color="$ACTIVE_BG" \
      background.border_width=1 \
      background.border_color="$ACTIVE_BORDER" \
      background.shadow.drawing=off \
      icon.color="$ACCENT" \
      label.color="$TEXT_PRIMARY"
  else
    # Slightly brighter icon if workspace has open windows inside it
    IDLE_ICON_COLOR="$TEXT_MUTED"
    if [ -n "$COUNT" ] && [ "$COUNT" -gt 0 ] 2>/dev/null; then
      IDLE_ICON_COLOR="$TEXT_SECONDARY"
    fi
    /opt/homebrew/bin/sketchybar --animate tanh 12 --set "$NAME" \
      label="$DISPLAY_LABEL" \
      background.height=24 \
      background.color="$PILL_BG" \
      background.border_width=1 \
      background.border_color="$PILL_BORDER" \
      background.shadow.drawing=off \
      icon.color="$IDLE_ICON_COLOR" \
      label.color="$TEXT_SECONDARY"
  fi
  exit 0
fi

# Hover handling: zero-subprocess, exclusive & atomic so no pill can ever get stuck
if [ "$TARGET" = "$FOCUSED" ]; then
  if [ "$SENDER" = "mouse.entered" ]; then
    /opt/homebrew/bin/sketchybar --animate tanh 8 --set "$NAME" \
      background.color=0x38ffffff
  elif [ "$SENDER" = "mouse.exited" ]; then
    /opt/homebrew/bin/sketchybar --animate tanh 10 --set "$NAME" \
      background.color="$ACTIVE_BG"
  fi
  exit 0
fi

if [ "$SENDER" = "mouse.entered" ]; then
  ARGS=()
  for sid in 1 2 3 4 5; do
    if [ "$sid" != "$FOCUSED" ] && [ "$sid" != "$TARGET" ]; then
      ARGS+=(
        --set "space.$sid"
        background.height=24
        background.color="$PILL_BG"
        background.border_width=1
        background.border_color="$PILL_BORDER"
        background.shadow.drawing=off
        label.color="$TEXT_SECONDARY"
      )
    fi
  done

  /opt/homebrew/bin/sketchybar --animate tanh 8 \
    "${ARGS[@]}" \
    --set "$NAME" \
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
