#!/bin/sh
# runs at every login: starts awww and sets the saved wallpaper
WALL=$(cat "$HOME/.config/hypr/current-wall" 2>/dev/null)
[ -f "$WALL" ] || WALL=$(ls "$HOME"/Pictures/Wallpapers/*.* 2>/dev/null | head -n1)
awww-daemon &
sleep 1
[ -n "$WALL" ] && awww img "$WALL" --transition-type none
