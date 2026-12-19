#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

TS_BIN="/Applications/Tailscale.app/Contents/MacOS/Tailscale"

if [ ! -x "$TS_BIN" ]; then
  /opt/homebrew/bin/sketchybar --set "$NAME" icon.color="$TEXT_MUTED" label="TS · N/A"
  exit 0
fi

STATUS_JSON=$("$TS_BIN" status --json 2>/dev/null)
BACKEND=$(echo "$STATUS_JSON" | /opt/homebrew/bin/jq -r '.BackendState // "Stopped"' 2>/dev/null)

if [ "$BACKEND" = "Running" ]; then
  ONLINE_PEERS=$(echo "$STATUS_JSON" | /opt/homebrew/bin/jq '[.Peer[]? | select(.Online == true)] | length' 2>/dev/null)
  /opt/homebrew/bin/sketchybar --set "$NAME" \
    icon="󰒄" \
    icon.color="$GREEN" \
    label="TS · ${ONLINE_PEERS:-0}" \
    label.color="$TEXT_PRIMARY"
else
  /opt/homebrew/bin/sketchybar --set "$NAME" \
    icon="󰒄" \
    icon.color="$TEXT_MUTED" \
    label="TS · Off" \
    label.color="$TEXT_MUTED"
fi
