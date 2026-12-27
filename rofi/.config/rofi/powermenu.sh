#!/usr/bin/env bash
# Project Mustafar — Rofi system & power menu (migrated from dmenu sys.sh)

chosen=$(printf "kill\nzzz\nreboot\nshutdown" | rofi -dmenu \
    -i \
    -p "SYSTEM" \
    -theme-str 'window { width: 320px; } listview { lines: 4; }')

case "$chosen" in
    kill)
        ps -u "$USER" -o pid,comm,%cpu,%mem --no-headers \
            | rofi -dmenu -i -p "KILL" \
                -theme-str 'window { width: 560px; } listview { lines: 10; }' \
            | awk '{print $1}' \
            | xargs -r kill
        ;;
    zzz)
        hyprlock
        ;;
    reboot)
        systemctl reboot -i
        ;;
    shutdown)
        hyprhalt --post-cmd "systemctl poweroff"
        ;;
    *)
        exit 0
        ;;
esac