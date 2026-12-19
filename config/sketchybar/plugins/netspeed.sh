#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

STATE_FILE="/tmp/sketchybar_netspeed_state"
IFACE=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')

if [ -z "$IFACE" ]; then
  /opt/homebrew/bin/sketchybar --set "$NAME" label="↓ 0K  ↑ 0K"
  exit 0
fi

# Read current cumulative bytes in/out on default interface
read -r RX TX <<< "$(netstat -ibn | awk -v iface="$IFACE" '$1 == iface && $3 ~ /Link/ {print $7, $10; exit}')"
NOW=$(date +%s)

if [ -z "$RX" ] || [ -z "$TX" ]; then
  /opt/homebrew/bin/sketchybar --set "$NAME" label="↓ 0K  ↑ 0K"
  exit 0
fi

format_rate() {
  local bps=$1
  if [ "$bps" -ge 1048576 ]; then
    awk -v b="$bps" 'BEGIN {printf "%.1fM", b/1048576}'
  elif [ "$bps" -ge 1024 ]; then
    awk -v b="$bps" 'BEGIN {printf "%.0fK", b/1024}'
  else
    printf "%dB" "$bps"
  fi
}

if [ -f "$STATE_FILE" ]; then
  read -r PREV_NOW PREV_RX PREV_TX < "$STATE_FILE"
  DT=$((NOW - PREV_NOW))
  if [ "$DT" -gt 0 ]; then
    DRX=$(( (RX - PREV_RX) / DT ))
    DTX=$(( (TX - PREV_TX) / DT ))
    [ "$DRX" -lt 0 ] && DRX=0
    [ "$DTX" -lt 0 ] && DTX=0
    DOWN=$(format_rate "$DRX")
    UP=$(format_rate "$DTX")
    /opt/homebrew/bin/sketchybar --set "$NAME" label="↓ ${DOWN}  ↑ ${UP}"
  fi
fi

echo "$NOW $RX $TX" > "$STATE_FILE"
