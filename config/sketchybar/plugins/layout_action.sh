#!/bin/bash

# One-click mouse layout actions for AeroSpace (triggered from SketchyBar Layout popup)
ACTION="$1"
AS="/opt/homebrew/bin/aerospace"
SB="/opt/homebrew/bin/sketchybar"
PLUGIN_DIR="$HOME/.config/sketchybar/plugins"

# Close popup immediately for snappy feel
"$SB" --set aerospace.layout popup.drawing=off

# Helper: collect all window IDs in the focused workspace (Bash 3.2 safe)
get_workspace_windows() {
  WIDS=()
  while IFS= read -r wid; do
    [ -n "$wid" ] && WIDS+=("$wid")
  done < <("$AS" list-windows --workspace focused --format '%{window-id}' 2>/dev/null)
}

# Helper: ensure every window in the current workspace is tiled before applying a tile layout
tile_all_in_workspace() {
  get_workspace_windows
  for wid in "${WIDS[@]}"; do
    "$AS" layout --window-id "$wid" tiling 2>/dev/null || true
  done
}

case "$ACTION" in
  columns)
    tile_all_in_workspace
    "$AS" flatten-workspace-tree 2>/dev/null || true
    "$AS" layout tiles horizontal 2>/dev/null || true
    "$AS" balance-sizes 2>/dev/null || true
    ;;
  rows)
    tile_all_in_workspace
    "$AS" flatten-workspace-tree 2>/dev/null || true
    "$AS" layout tiles vertical 2>/dev/null || true
    "$AS" balance-sizes 2>/dev/null || true
    ;;
  grid)
    tile_all_in_workspace
    "$AS" flatten-workspace-tree 2>/dev/null || true
    "$AS" layout tiles horizontal 2>/dev/null || true
    get_workspace_windows
    COUNT=${#WIDS[@]}
    if [ "$COUNT" -ge 3 ]; then
      "$AS" focus --window-id "${WIDS[1]}" 2>/dev/null || true
      "$AS" join-with left 2>/dev/null || true
    fi
    if [ "$COUNT" -ge 4 ]; then
      "$AS" focus --window-id "${WIDS[3]}" 2>/dev/null || true
      "$AS" join-with left 2>/dev/null || true
    fi
    "$AS" balance-sizes 2>/dev/null || true
    ;;
  accordion)
    tile_all_in_workspace
    "$AS" layout accordion horizontal vertical 2>/dev/null || true
    ;;
  float)
    # Toggle ALL windows in the current workspace cleanly between floating and tiled
    HAS_TILED=0
    WIDS=()
    while IFS='|' read -r wid layout; do
      [ -z "$wid" ] && continue
      WIDS+=("$wid")
      if [ "$layout" != "floating" ]; then
        HAS_TILED=1
      fi
    done < <("$AS" list-windows --workspace focused --format '%{window-id}|%{window-parent-container-layout}' 2>/dev/null)

    if [ "$HAS_TILED" -eq 1 ]; then
      for wid in "${WIDS[@]}"; do
        "$AS" layout --window-id "$wid" floating 2>/dev/null || true
      done
    else
      for wid in "${WIDS[@]}"; do
        "$AS" layout --window-id "$wid" tiling 2>/dev/null || true
      done
      "$AS" balance-sizes 2>/dev/null || true
    fi
    ;;
  fullscreen)
    "$AS" fullscreen 2>/dev/null || true
    ;;
  balance)
    "$AS" balance-sizes 2>/dev/null || true
    ;;
esac

# Immediately refresh layout pill label
NAME="aerospace.layout" "$PLUGIN_DIR/layout.sh"
"$SB" --update
