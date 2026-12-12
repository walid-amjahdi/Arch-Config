# Arch Linux + Hyprland Dotfiles

Complete, reproducible Arch Linux + Hyprland (Lua) setup with three switchable themes (**Teal**, **Dragon**, and **Dinosaur**), custom Fastfetch icons, a Windows-style Rofi clipboard manager, and VirtualBox Guest Additions support.

## Quick Install (Fresh Arch Linux)

```bash
git clone https://github.com/walid-amjahdi/Arch-Config.git
cd Arch-Config
chmod +x install.sh
./install.sh
```

To deploy only configs & wallpapers (without reinstalling packages):

```bash
./install.sh --configs-only
```

## Included Themes

Switch anytime with **`SUPER + T`** / **`ALT + T`** or from the terminal:

```sh
~/.config/hypr/theme-switch.sh teal      # Original Teal / Hacker theme
~/.config/hypr/theme-switch.sh dragon    # Shadow Dragon (obsidian/slate/steel-blue + custom dragon icon)
~/.config/hypr/theme-switch.sh dinosaur  # Jurassic Dinosaur (forest green/amber + custom T-Rex icon)
```

## Keybindings (`SUPER` or `ALT`)

| Shortcut | Action |
|---|---|
| `MOD + Q` / `MOD + Enter` | Open `foot` terminal |
| `MOD + R` | Rofi app launcher |
| `MOD + T` | Rofi theme switcher (`teal` / `dragon` / `dinosaur`) |
| `MOD + V` | Windows-style Clipboard History (`Enter` copy, `Alt+D` delete, `Alt+C` clear) |
| `MOD + 1..9, 0` | Switch to workspace 1–10 |
| `MOD + SHIFT + 1..9, 0` | Move active window to workspace 1–10 |
| `MOD + Scroll` | Cycle workspaces |
| `MOD + C` | Close window |
| `MOD + F` | Fullscreen |
| `MOD + E` | `yazi` file manager in `foot` |
| `MOD + B` | Brave browser |
| `MOD + S` | Region screenshot (`hyprshot`) |
| `MOD + L` | Lock screen (`hyprlock`) |
| `MOD + N` | Toggle notifications (`swaync`) |

## Repository Layout

- `packages.txt` — Explicitly installed official Arch packages (`pacman -Qqen`)
- `aur-packages.txt` — Explicitly installed AUR packages (`yay`)
- `config/` — All `~/.config/` directories (`hypr`, `hypr-themes`, `waybar`, `rofi`, `foot`, `fastfetch`, `wal`, `imv`, `mpd`)
- `home/` — `.bashrc` and `.bash_profile`
- `Pictures/Wallpapers/` — Wallpapers and Fastfetch PNG icons
- `install.sh` — Full automated setup script
