<div align="center">

# 🐉 Arch Linux + Hyprland Dotfiles

**A one-command post-install setup for AMD and Intel laptops (Italian keyboard) on a fresh base Arch Linux install, featuring switchable Teal, Dragon, and Dinosaur themes.**

[![OS](https://img.shields.io/badge/OS-Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)](https://archlinux.org/)
[![WM](https://img.shields.io/badge/WM-Hyprland%20(Lua)-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)](https://hyprland.org/)
[![Terminal](https://img.shields.io/badge/Terminal-foot-4D4D4D?style=for-the-badge)](https://codeberg.org/dnkl/foot)
[![Shell](https://img.shields.io/badge/Launcher-Rofi-C34043?style=for-the-badge)](https://github.com/davatorium/rofi)

</div>

---

## ✨ Features

- **3 Instant Themes** (`SUPER + T`) — switch live without losing your setup:
  - 🩵 **Teal** — Clean original hacker/teal setup (`hacker.png`, compact 0px gaps).
  - 🐉 **Dragon (Shadow Dragon)** — Cool obsidian, slate & steel-blue palette (`#14161b`, `#8ba4b0`, `#c4c7d5`) with a custom 512×512 coiled dragon Fastfetch emblem.
  - 🦖 **Dinosaur (Jurassic)** — Deep forest green & fossil amber palette (`#0d1510`, `#7aa864`, `#d99b26`) with a custom 512×512 T-Rex Fastfetch emblem.
- **AMD & Intel Ready** — Automatically detects AMD or Intel CPUs (`amd-ucode` / `intel-ucode`) and integrated GPUs (`vulkan-radeon` / `vulkan-intel` + `intel-media-driver`), alongside `mesa`, `sof-firmware`, `power-profiles-daemon`, `bluetooth`, `brightnessctl`, `zram-generator`, and Italian (`it`) keyboard layout. *(NVIDIA GPUs are detected with a warning; NVIDIA drivers must be installed manually.)*
- **Sixel Fastfetch Logos** — Crisp PNG icons rendered directly inside `foot` via `sixel`.
- **Windows-Style Clipboard History** (`SUPER + V`) — Floating `cliphist` + `rofi` popup with search, `Enter` to copy, `Alt+D` to delete, and `Alt+C` to clear all.
- **Dynamic Pywal Integration** — Automatically updates `foot`, `rofi`, and `waybar` colors on theme switch.

---

## 🚀 Fresh Base Arch Install Steps

Log in as your normal user (with `sudo` privileges — do **not** run `install.sh` as `root`):

1. **Install base Arch Linux** (with a normal user in `wheel` and `sudo` configured).
2. **Connect to the internet** (e.g., via `iwctl` or Ethernet).
3. **Install `git`:**
   ```bash
   sudo pacman -Sy --needed git
   ```
4. **Clone this repository:**
   ```bash
   git clone https://github.com/walid-amjahdi/Arch-Config.git
   cd Arch-Config
   ```
5. **Run the installer:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
6. **Reboot** so `amd-ucode`, `sddm`, `NetworkManager`, `bluetooth`, and `power-profiles-daemon` start cleanly:
   ```bash
   sudo reboot
   ```

To deploy **only configs & wallpapers** without reinstalling packages:

```bash
./install.sh --configs-only
```

---

## 🎨 Switching Themes

Press **`SUPER + T`** to open the Rofi theme picker, or run:

```sh
~/.config/hypr/theme-switch.sh teal      # Original Teal / Hacker theme
~/.config/hypr/theme-switch.sh dragon    # Shadow Dragon theme
~/.config/hypr/theme-switch.sh dinosaur  # Jurassic Dinosaur theme
```

Extra downloaded wallpapers are included in `Pictures/Wallpapers/wall/` and can be applied anytime with:

```sh
~/.config/hypr/wall.sh ~/Pictures/Wallpapers/wall/dragon/dragon_warrior.jpg
```

---

## ⌨️ Keybindings

| Shortcut | Action |
|---|---|
| `SUPER + Q` / `SUPER + Enter` | Open `foot` terminal |
| `SUPER + R` | Open Rofi app launcher |
| `SUPER + T` | Open Rofi **Theme Switcher** (`teal` / `dragon` / `dinosaur`) |
| `SUPER + V` | Open **Clipboard History** (`Enter` copy · `Alt+D` delete · `Alt+C` clear) |
| `SUPER + 1..9, 0` | Switch to workspace `1–10` |
| `SUPER + SHIFT + 1..9, 0` | Move active window to workspace `1–10` |
| `SUPER + Scroll` | Cycle through workspaces |
| `SUPER + C` | Close active window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + E` | File manager (`yazi` in `foot`) |
| `SUPER + B` | Launch Brave browser |
| `SUPER + P` | Music player (`rmpc` in `foot`) |
| `SUPER + K` | Launch Antigravity IDE |
| `SUPER + S` | Region screenshot (`hyprshot`) |
| `SUPER + L` | Lock screen (`hyprlock`) |
| `SUPER + N` | Toggle notifications (`swaync`) |
| `XF86AudioRaiseVolume` / `LowerVolume` | Adjust volume (`wpctl`, 5% steps) |
| `XF86AudioMute` / `AudioMicMute` | Toggle speaker / mic mute (`wpctl`) |
| `XF86MonBrightnessUp` / `Down` | Adjust screen brightness (`brightnessctl`, 5% steps) |

---

## 📁 Repository Structure

```text
Arch-Config/
├── install.sh              # One-command post-install Arch + Hyprland setup
├── packages.txt            # Official Arch packages (pacman -Qqen + AMD laptop deps)
├── aur-packages.txt        # AUR packages (yay)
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
