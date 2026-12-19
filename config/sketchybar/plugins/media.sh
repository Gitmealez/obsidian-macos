#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

# Handle click to play/pause
if [ "$1" = "toggle" ]; then
  if pgrep -xq "Spotify"; then
    osascript -e 'tell application "Spotify" to playpause' 2>/dev/null
  elif pgrep -xq "Music"; then
    osascript -e 'tell application "Music" to playpause' 2>/dev/null
  fi
  sleep 0.2
fi

STATE=""
TRACK=""
ARTIST=""

# Check Spotify if running
if pgrep -xq "Spotify"; then
  STATE=$(osascript -e 'tell application "Spotify" to player state as string' 2>/dev/null)
  if [ "$STATE" = "playing" ] || [ "$STATE" = "paused" ]; then
    TRACK=$(osascript -e 'tell application "Spotify" to name of current track' 2>/dev/null)
    ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track' 2>/dev/null)
  fi
fi

# Fallback to Apple Music if running and Spotify isn't playing
if [ "$STATE" != "playing" ] && pgrep -xq "Music"; then
  MSTATE=$(osascript -e 'tell application "Music" to player state as string' 2>/dev/null)
  if [ "$MSTATE" = "playing" ] || [ "$MSTATE" = "paused" ]; then
    STATE="$MSTATE"
    TRACK=$(osascript -e 'tell application "Music" to name of current track' 2>/dev/null)
    ARTIST=$(osascript -e 'tell application "Music" to artist of current track' 2>/dev/null)
  fi
fi

if [ "$STATE" = "playing" ] && [ -n "$TRACK" ]; then
  LABEL="${ARTIST:+$ARTIST — }$TRACK"
  /opt/homebrew/bin/sketchybar --set media drawing=on icon="󰎈" icon.color="$ACCENT" label="$LABEL"
elif [ "$STATE" = "paused" ] && [ -n "$TRACK" ]; then
  LABEL="${ARTIST:+$ARTIST — }$TRACK"
  /opt/homebrew/bin/sketchybar --set media drawing=on icon="󰏤" icon.color="$TEXT_MUTED" label="$LABEL"
else
  /opt/homebrew/bin/sketchybar --set media drawing=off
fi
