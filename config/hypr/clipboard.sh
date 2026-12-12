#!/bin/sh
# Windows-like clipboard history popup using cliphist + rofi
# Enter: copy selected | Alt+D: delete item | Alt+C: clear all

while true; do
    CHOICE=$(cliphist list | rofi -dmenu \
        -theme "$HOME/.config/rofi/clipboard.rasi" \
        -p "Clipboard" \
        -display-columns 2 \
        -mesg "Enter: Copy  |  Alt+D: Delete  |  Alt+C: Clear All" \
        -kb-custom-1 "Alt+d" \
        -kb-custom-2 "Alt+c")
    EXIT_CODE=$?

    case "$EXIT_CODE" in
        0)
            [ -n "$CHOICE" ] && printf '%s\n' "$CHOICE" | cliphist decode | wl-copy
            exit 0
            ;;
        10)
            [ -n "$CHOICE" ] && printf '%s\n' "$CHOICE" | cliphist delete
            ;;
        11)
            cliphist wipe
            exit 0
            ;;
        *)
            exit 0
            ;;
    esac
done
