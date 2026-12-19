#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

echo "==> Installing Homebrew packages & apps..."
brew bundle --file="$REPO_DIR/Brewfile"

echo "==> Installing configs into ~/.config..."
mkdir -p ~/.config/{aerospace,borders,ghostty/shaders,sketchybar/plugins} ~/Pictures/{Wallpapers,Screenshots}
cp "$REPO_DIR/config/aerospace/aerospace.toml" ~/.config/aerospace/
cp "$REPO_DIR/config/borders/bordersrc" ~/.config/borders/
cp "$REPO_DIR/config/ghostty/config" ~/.config/ghostty/
cp "$REPO_DIR/config/ghostty/shaders/obsidian-cursor.glsl" ~/.config/ghostty/shaders/
cp "$REPO_DIR/config/sketchybar/colors.sh" ~/.config/sketchybar/
cp "$REPO_DIR/config/sketchybar/sketchybarrc" ~/.config/sketchybar/
cp "$REPO_DIR/config/sketchybar/plugins/"*.sh ~/.config/sketchybar/plugins/
cp "$REPO_DIR/config/starship.toml" ~/.config/
cp "$REPO_DIR/wallpapers/minimal-monochrome-3440x1440.png" ~/Pictures/Wallpapers/

chmod +x ~/.config/borders/bordersrc ~/.config/sketchybar/colors.sh ~/.config/sketchybar/sketchybarrc ~/.config/sketchybar/plugins/*.sh

echo "==> Applying macOS speed & UX defaults..."
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.25
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock expose-animation-duration -float 0.12
defaults write com.apple.dock workspaces-auto-swoosh -bool false
defaults write com.apple.dock mru-spaces -bool false
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
defaults write com.apple.finder DisableAllAnimations -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
killall Dock 2>/dev/null || true

echo "==> Registering Ghostty for shell scripts..."
duti -s com.mitchellh.ghostty .command all
duti -s com.mitchellh.ghostty .sh all
duti -s com.mitchellh.ghostty .zsh all
duti -s com.mitchellh.ghostty .bash all
duti -s com.mitchellh.ghostty public.shell-script all

echo "==> Applying wallpaper..."
osascript -e "tell application \"System Events\" to tell every desktop to set picture to POSIX file \"$HOME/Pictures/Wallpapers/minimal-monochrome-3440x1440.png\""

echo "==> Starting services..."
brew services start felixkratz/formulae/borders
brew services start felixkratz/formulae/sketchybar
open -a AeroSpace || true
open -a Thaw || true
open -a Muro || true

echo ""
echo "Done! Add this line to your ~/.zshrc to enable the shell & Starship prompt:"
echo "  source \"$REPO_DIR/config/zsh/obsidian.zsh\""
