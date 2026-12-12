#!/bin/sh
# usage: wall.sh /path/to/image  -> sets wallpaper, remembers it, applies the fixed teal palette
echo "$1" > "$HOME/.config/hypr/current-wall"
awww img "$1" && wal --theme teal -n -q
pkill -SIGUSR2 waybar 2>/dev/null
