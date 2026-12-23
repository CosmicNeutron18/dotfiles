#!/usr/bin/env bash
set -euo pipefail

current=$(powerprofilesctl get)

# Allow passing "next" or a specific profile name, otherwise open fuzzel menu
if [[ "${1:-}" == "next" ]]; then
    case "$current" in
        "power-saver") choice="balanced" ;;
        "balanced")    choice="performance" ;;
        *)             choice="power-saver" ;;
    esac
elif [[ -n "${1:-}" ]]; then
    choice="$1"
else
    choice=$(printf "performance\nbalanced\npower-saver" | fuzzel --dmenu --prompt="Profile ($current) > " --lines=3 --width=30) || exit 0
fi

# Validate and apply
if [[ "$choice" == "performance" || "$choice" == "balanced" || "$choice" == "power-saver" ]]; then
    if [[ "$choice" == "$current" ]]; then
        notify-send -t 2000 "Power Profile" "Already in $choice mode"
    else
        powerprofilesctl set "$choice"
        notify-send -t 2500 "Power Profile" "Switched from $current -> $choice"
    fi
else
    notify-send -u critical "Power Profile" "Invalid profile: $choice"
    exit 1
fi
