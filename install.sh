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
    echo "==> Detecting CPU and GPU hardware..."
    HW_PKGS=()

    if grep -q "AuthenticAMD" /proc/cpuinfo 2>/dev/null; then
        echo "    CPU: AMD detected -> adding amd-ucode"
        HW_PKGS+=("amd-ucode")
    elif grep -q "GenuineIntel" /proc/cpuinfo 2>/dev/null; then
        echo "    CPU: Intel detected -> adding intel-ucode"
        HW_PKGS+=("intel-ucode")
    else
        echo "    CPU: Unknown vendor -> skipping microcode"
    fi

    for dev in /sys/bus/pci/devices/*; do
        [[ -f "$dev/class" && -f "$dev/vendor" ]] || continue
        DEV_CLASS="$(cat "$dev/class" 2>/dev/null || true)"
        [[ "$DEV_CLASS" == 0x03* ]] || continue
        VENDOR="$(cat "$dev/vendor" 2>/dev/null || true)"
        case "$VENDOR" in
            0x1002)
                echo "    GPU: AMD ($VENDOR) detected -> adding vulkan-radeon"
                HW_PKGS+=("vulkan-radeon")
                ;;
            0x8086)
                echo "    GPU: Intel ($VENDOR) detected -> adding vulkan-intel intel-media-driver"
                HW_PKGS+=("vulkan-intel" "intel-media-driver")
                ;;
            0x10de)
                echo "    WARNING: NVIDIA GPU ($VENDOR) detected. NVIDIA drivers are not installed automatically."
                ;;
            *)
                echo "    GPU: Other display device ($VENDOR) detected."
                ;;
        esac
    done

    mapfile -t PACKAGES < <(cat "$REPO_DIR/packages.txt"; printf '%s\n' "${HW_PKGS[@]}")
    mapfile -t PACKAGES < <(printf '%s\n' "${PACKAGES[@]}" | awk 'NF && !seen[$0]++')

    echo "==> [1/5] Installing official Arch packages..."
    sudo pacman -Syu --needed --noconfirm "${PACKAGES[@]}"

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

echo "==> [5/5] Configuring zram, system services, keymap, and bootloader..."
sudo tee /etc/systemd/zram-generator.conf >/dev/null <<'EOF'
[zram0]
zram-size = min(ram / 2, 4096)
EOF

sudo systemctl enable NetworkManager sddm bluetooth power-profiles-daemon fstrim.timer systemd-timesyncd
sudo localectl set-keymap it
sudo localectl set-x11-keymap it

if [[ -f /boot/grub/grub.cfg ]]; then
    sudo grub-mkconfig -o /boot/grub/grub.cfg
fi

systemctl --user enable mpd.service 2>/dev/null || true

echo ""
echo "Done! Reboot now to load microcode, zram, SDDM, and all system services."
