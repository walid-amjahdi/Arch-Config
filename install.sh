#!/usr/bin/env bash
set -euo pipefail

if [[ "$EUID" -eq 0 ]]; then
    echo "Error: Do not run install.sh as root. Run as your normal user with sudo privileges." >&2
    exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIGS_ONLY=false

if [[ "${1:-}" == "--configs-only" ]]; then
    CONFIGS_ONLY=true
fi

echo "==> Arch + Hyprland Dotfiles Installer"
echo "    Repo: $REPO_DIR"
echo "    User: $USER ($HOME)"

if [[ "$CONFIGS_ONLY" == false ]]; then
    echo "==> [1/5] Installing official Arch packages..."
    sudo pacman -Syu --needed --noconfirm - < "$REPO_DIR/packages.txt"

    echo "==> [2/5] Installing yay-bin (if missing) and AUR packages..."
    if ! command -v yay >/dev/null 2>&1; then
        TMP_YAY="$(mktemp -d)"
        sudo pacman -S --needed --noconfirm git base-devel
        git clone https://aur.archlinux.org/yay-bin.git "$TMP_YAY/yay-bin"
        (cd "$TMP_YAY/yay-bin" && makepkg -si --noconfirm)
        rm -rf "$TMP_YAY"
    fi
    if [[ -s "$REPO_DIR/aur-packages.txt" ]]; then
        grep -v '^yay-bin$' "$REPO_DIR/aur-packages.txt" | xargs -r yay -S --needed --noconfirm
    fi
else
    echo "==> Skipping package installation (--configs-only)"
fi

echo "==> [3/5] Deploying configs, directories, and wallpapers..."
mkdir -p "$HOME/.config" "$HOME/Pictures/Wallpapers" "$HOME/Music" "$HOME/.config/mpd/playlists"

cp -a "$REPO_DIR/home/.bashrc" "$HOME/.bashrc"
cp -a "$REPO_DIR/home/.bash_profile" "$HOME/.bash_profile"

for dir in hypr hypr-themes waybar rofi foot fastfetch wal imv mpd; do
    mkdir -p "$HOME/.config/$dir"
    cp -a "$REPO_DIR/config/$dir/." "$HOME/.config/$dir/"
done

cp -a "$REPO_DIR/Pictures/Wallpapers/." "$HOME/Pictures/Wallpapers/"

# Adapt hardcoded /home/dev paths if installing under a different user
if [[ "$HOME" != "/home/dev" ]]; then
    find "$HOME/.config/hypr" "$HOME/.config/rofi" "$HOME/.config/foot" \
        -type f -exec sed -i "s|/home/dev|$HOME|g" {} +
fi

# Ensure icon symlinks and script permissions
ln -sf "$HOME/Pictures/Wallpapers/icon/dragon_custom.png" "$HOME/.config/hypr-themes/dragon/icon.png"
ln -sf "$HOME/Pictures/Wallpapers/icon/dinosaur_custom.png" "$HOME/.config/hypr-themes/dinosaur/icon.png"
chmod +x "$HOME/.config/hypr/"*.sh

echo "==> [4/5] Initializing pywal theme..."
ACTIVE_THEME="$(cat "$HOME/.config/hypr/current-theme" 2>/dev/null || echo "teal")"
if command -v wal >/dev/null 2>&1; then
    wal --theme "$ACTIVE_THEME" -n -q || true
fi

echo "==> [5/5] Enabling system services, keymap, and bootloader..."
sudo systemctl enable NetworkManager sddm bluetooth power-profiles-daemon
sudo localectl set-keymap it
sudo localectl set-x11-keymap it

if [[ -f /boot/grub/grub.cfg ]]; then
    sudo grub-mkconfig -o /boot/grub/grub.cfg
fi

systemctl --user enable mpd.service 2>/dev/null || true

echo ""
echo "Done! Reboot now to load the AMD microcode, SDDM, and all system services."
