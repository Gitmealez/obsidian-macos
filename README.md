# Obsidian Minimal — Custom macOS Environment

A clean, **Minimal White on Obsidian** custom macOS setup tuned for Apple Silicon + ultrawide displays (`3440 × 1440`), designed to be **100% mouse-friendly** while still supporting fast keyboard workflows and keeping SIP enabled.

---

## Stack Overview

| Layer | Tool | Role |
| :--- | :--- | :--- |
| **Window Manager** | [AeroSpace](https://github.com/nikitabobko/AeroSpace) | 5 independent workspaces (`1 · Code`, `2 · Web`, `3 · AI`, `4 · Comms`, `5 · Docs`), ultrawide gaps, auto-floating utility apps |
| **Active Focus Ring** | [JankyBorders](https://github.com/FelixKratz/JankyBorders) | Crisp `3px` rounded minimal white border around the focused window |
| **Custom Status Bar** | [SketchyBar](https://github.com/FelixKratz/SketchyBar) | Zero-redundancy floating frosted obsidian bar with live workspace window counts, 1-click Layout Menu (Columns / 2×2 Grid / Rows / Accordion / Float / Fullscreen), Balance, Now Playing, Live `↓ / ↑` Network Speed, and Tailscale status |
| **Native Menu Bar** | [Thaw](https://getthaw.app) | Cleans up & styles the native macOS top menu bar (macOS 26/27 compatible fork of Ice) |
| **Live 4K Wallpaper** | [Muro](https://github.com/MrRockySL/muro) | Native Swift/SwiftUI hardware-accelerated 4K video wallpaper engine (~1% CPU, 0% when covered) + included static 3440×1440 monochrome architectural wallpaper |
| **Terminal** | [Ghostty](https://ghostty.org) | Borderless frosted obsidian glass (`#0B0D12`), `JetBrainsMono Nerd Font`, custom white cursor-trail GLSL shader, Claude Code `Option`-as-`Alt` support |
| **Prompt & CLI** | [Starship](https://starship.rs) + Zsh | Minimal white/silver prompt + `eza`, `bat`, `fzf`, `zoxide`, `ripgrep`, `fd`, `btop`, `jq`, `duti` |

---

## Mouse-First Controls (SketchyBar)

- **Left-click `1..5` workspace pills:** Switch to that workspace (each pill shows its live window count).
- **Right-click (or Shift+click) `1..5` workspace pills:** Move the currently focused window straight into that workspace.
- **Click `Tiled` (right side):** Opens the 1-click Layout Menu:
  - **Columns (Vertical)** — flattens all windows into equal vertical columns
  - **2×2 Grid (Rectangles)** — automatically arranges 3–4 windows into 4 equal rectangles in one click
  - **Rows (Horizontal)** — stacks windows horizontally
  - **Accordion Cards** — overlapping full-height cards
  - **Toggle Float / Tile** — pop the active window out of or back into the grid
  - **Toggle Fullscreen** — maximize/unmaximize active window
- **Click `Balance`:** Resets all tiled windows in the current workspace to equal sizes.
- **Click `Now Playing` (center):** Play / Pause Spotify or Apple Music.
- **Click `Tailscale`:** Opens Tailscale.

*(All actions also have optional `Option`-key shortcuts in `config/aerospace/aerospace.toml`.)*

---

## Quick Install

```bash
git clone https://github.com/Gitmealez/obsidian-macos.git
cd obsidian-macos
chmod +x install.sh
./install.sh
```

Then add this line to your `~/.zshrc`:

```zsh
source "/path/to/obsidian-macos/config/zsh/obsidian.zsh"
```

> **macOS Permissions:** Grant **Accessibility** to **AeroSpace** and **Thaw** (plus Screen Recording / Menu Bar Layout Access for Thaw) when prompted on first launch.

---

## Repo Structure

```text
obsidian-macos/
├── Brewfile
├── install.sh
├── config/
│   ├── aerospace/aerospace.toml
│   ├── borders/bordersrc
│   ├── ghostty/
│   │   ├── config
│   │   └── shaders/obsidian-cursor.glsl
│   ├── sketchybar/
│   │   ├── colors.sh
│   │   ├── sketchybarrc
│   │   └── plugins/
│   ├── starship.toml
│   └── zsh/obsidian.zsh
└── wallpapers/
    └── minimal-monochrome-3440x1440.png
```
