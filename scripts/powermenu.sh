#!/usr/bin/env bash

choice=$(printf "Shutdown\nRestart\nSuspend\nLogout" | fuzzel --dmenu --prompt="Power > " --lines=4 --width=25)

case "$choice" in
    "Shutdown")
        systemctl poweroff
        ;;
    "Restart")
        systemctl reboot
        ;;
    "Suspend")
        systemctl suspend
        ;;
    "Logout")
        command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'
        ;;
    *)
        exit 0
        ;;
esac
