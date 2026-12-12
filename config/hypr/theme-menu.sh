#!/bin/sh
# Rofi theme picker for Hyprland themes
CURRENT=$(cat "$HOME/.config/hypr/current-theme" 2>/dev/null || echo "teal")
CHOICE=$(printf "dragon  - Dragon (Kanagawa Fire)\ndinosaur - Dinosaur (Jurassic)\nteal    - Teal (Original)" | rofi -dmenu -i -p "Theme [$CURRENT]")
[ -z "$CHOICE" ] && exit 0
THEME=$(echo "$CHOICE" | awk '{print $1}')
exec "$HOME/.config/hypr/theme-switch.sh" "$THEME"
