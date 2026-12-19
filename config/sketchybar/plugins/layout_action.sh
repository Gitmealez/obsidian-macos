#!/bin/bash

# One-click mouse layout actions for AeroSpace (triggered from SketchyBar Layout popup)
ACTION="$1"
AS="/opt/homebrew/bin/aerospace"
SB="/opt/homebrew/bin/sketchybar"

# Close popup immediately for snappy feel
"$SB" --set aerospace.layout popup.drawing=off

case "$ACTION" in
  columns)
    "$AS" flatten-workspace-tree
    "$AS" layout tiles horizontal
    "$AS" balance-sizes
    ;;
  rows)
    "$AS" flatten-workspace-tree
    "$AS" layout tiles vertical
    "$AS" balance-sizes
    ;;
  grid)
    # Automatically arrange windows in the current workspace into a 2x2 grid!
    "$AS" flatten-workspace-tree
    "$AS" layout tiles horizontal
    WIDS=()
    while IFS= read -r wid; do
      [ -n "$wid" ] && WIDS+=("$wid")
    done < <("$AS" list-windows --workspace focused --format '%{window-id}' 2>/dev/null)
    COUNT=${#WIDS[@]}
    if [ "$COUNT" -ge 3 ]; then
      "$AS" focus --window-id "${WIDS[1]}"
      "$AS" join-with left
    fi
    if [ "$COUNT" -ge 4 ]; then
      "$AS" focus --window-id "${WIDS[3]}"
      "$AS" join-with left
    fi
    "$AS" balance-sizes
    ;;
  accordion)
    "$AS" layout accordion horizontal vertical
    ;;
  float)
    "$AS" layout floating tiling
    ;;
  fullscreen)
    "$AS" fullscreen
    ;;
  balance)
    "$AS" balance-sizes
    ;;
esac

"$SB" --update
