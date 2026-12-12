<div align="center">

# 🐉 Arch Linux + Hyprland Dotfiles

**A reproducible, theme-switchable Arch Linux + Hyprland (Lua) environment with custom Dragon, Dinosaur, and Teal profiles.**

[![OS](https://img.shields.io/badge/OS-Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)](https://archlinux.org/)
[![WM](https://img.shields.io/badge/WM-Hyprland%20(Lua)-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)](https://hyprland.org/)
[![Terminal](https://img.shields.io/badge/Terminal-foot-4D4D4D?style=for-the-badge)](https://codeberg.org/dnkl/foot)
[![Shell](https://img.shields.io/badge/Launcher-Rofi-C34043?style=for-the-badge)](https://github.com/davatorium/rofi)

</div>

---

## ✨ Features

- **3 Instant Themes** (`SUPER + T` / `ALT + T`) — switch live without losing your setup:
  - 🩵 **Teal** — Clean original hacker/teal setup (`hacker.png`, compact 0px gaps).
  - 🐉 **Dragon (Shadow Dragon)** — Cool obsidian, slate & steel-blue palette (`#14161b`, `#8ba4b0`, `#c4c7d5`) with a custom 512×512 coiled dragon Fastfetch emblem.
  - 🦖 **Dinosaur (Jurassic)** — Deep forest green & fossil amber palette (`#0d1510`, `#7aa864`, `#d99b26`) with a custom 512×512 T-Rex Fastfetch emblem.
- **Sixel Fastfetch Logos** — Crisp PNG icons rendered directly inside `foot` via `sixel`.
- **Windows-Style Clipboard History** (`SUPER + V` / `ALT + V`) — Floating `cliphist` + `rofi` popup with search, `Enter` to copy, `Alt+D` to delete, and `Alt+C` to clear all.
- **Dynamic Pywal Integration** — Automatically updates `foot`, `rofi`, and `waybar` colors on theme switch.
- **VirtualBox Ready** — Includes `VBoxClient --clipboard`, `VBoxClient --draganddrop`, `VBoxDRMClient` auto-resize, and `vboxsf` shared folder setup.
- **One-Command Reproducible Install** — Installs all official `pacman` + AUR (`yay`) packages, deploys configs, wallpapers, and icons, and adapts `$HOME` paths automatically.

---

## 🚀 Quick Install (Fresh Arch Linux)

```bash
git clone https://github.com/walid-amjahdi/Arch-Config.git
cd Arch-Config
chmod +x install.sh
./install.sh
```

To deploy **only configs & wallpapers** without reinstalling packages:

```bash
./install.sh --configs-only
```

---

## 🎨 Switching Themes

Press **`SUPER + T`** (or **`ALT + T`**) to open the Rofi theme picker, or run:

```sh
~/.config/hypr/theme-switch.sh teal      # Original Teal / Hacker theme
~/.config/hypr/theme-switch.sh dragon    # Shadow Dragon theme
~/.config/hypr/theme-switch.sh dinosaur  # Jurassic Dinosaur theme
```

Extra downloaded wallpapers from GitHub (`ShadowXG_Hyprland_Glassy`, `orangci/walls`, `ladybug-me/wallpaper-collection`) are included in `Pictures/Wallpapers/wall/` and can be applied anytime with:

```sh
~/.config/hypr/wall.sh ~/Pictures/Wallpapers/wall/dragon/dragon_warrior.jpg
```

---

## ⌨️ Keybindings

All bindings work with either **`SUPER`** or **`ALT`** (VM-friendly):

| Shortcut | Action |
|---|---|
| `MOD + Q` / `MOD + Enter` | Open `foot` terminal |
| `MOD + R` | Open Rofi app launcher |
| `MOD + T` | Open Rofi **Theme Switcher** (`teal` / `dragon` / `dinosaur`) |
| `MOD + V` | Open **Clipboard History** (`Enter` copy · `Alt+D` delete · `Alt+C` clear) |
| `MOD + 1..9, 0` | Switch to workspace `1–10` |
| `MOD + SHIFT + 1..9, 0` | Move active window to workspace `1–10` |
| `MOD + Scroll` | Cycle through workspaces |
| `MOD + C` | Close active window |
| `MOD + F` | Toggle fullscreen |
| `MOD + E` | File manager (`yazi` in `foot`) |
| `MOD + B` | Launch Brave browser |
| `MOD + P` | Music player (`rmpc` in `foot`) |
| `MOD + K` | Launch Antigravity IDE |
| `MOD + S` | Region screenshot (`hyprshot`) |
| `MOD + L` | Lock screen (`hyprlock`) |
| `MOD + N` | Toggle notifications (`swaync`) |

---

## 📁 Repository Structure

```text
Arch-Config/
├── install.sh              # Full automated Arch + Hyprland installer
├── packages.txt            # Explicit official Arch packages (pacman -Qqen)
├── aur-packages.txt        # Explicit AUR packages (yay)
├── home/                   # .bashrc & .bash_profile
├── Pictures/Wallpapers/    # Wallpapers + custom Fastfetch PNG icons
└── config/
    ├── hypr/               # hyprland.lua, theme-switch.sh, clipboard.sh, hyprlock, hypridle
    ├── hypr-themes/        # teal, dragon, dinosaur profiles (waybar, fastfetch, meta.conf)
    ├── waybar/             # Status bar config & CSS
    ├── rofi/               # Launcher & clipboard Rofi themes
    ├── foot/               # foot terminal config
    ├── fastfetch/          # Fastfetch system info config
    ├── wal/                # Pywal colorschemes & templates
    ├── imv/                # Image viewer config
    └── mpd/                # Music Player Daemon config
```

---

## 🖥️ VirtualBox Guest Additions Notes

If running inside VirtualBox on Arch Linux:
- `install.sh` automatically enables `vboxservice.service`, adds `$USER` to `vboxsf`, and sets `/media` to `755`.
- Avoid running the VirtualBox Guest Additions `.run` ISO installer alongside Arch's `virtualbox-guest-utils` package—stick to `virtualbox-guest-utils` only.
