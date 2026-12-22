#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$HOME/Pictures/Screenshots"
DIRECT_DIR="$BASE_DIR/Direct"
SATTY_DIR="$BASE_DIR/satty"

mkdir -p "$DIRECT_DIR" "$SATTY_DIR"

case "${1:-}" in
    "direct")
        FILE="$DIRECT_DIR/$(date +%Y-%m-%d_%H-%M-%S).png"
        grim "$FILE"
        wl-copy < "$FILE"
        notify-send "Screenshot Saved" "Full screen saved to Direct & copied to clipboard"
        ;;
    "edit")
        # Pipe uncompressed PPM directly to satty for instant startup
            grim -t ppm - | GSK_RENDERER=gl satty \

            --filename - \
            --fullscreen \
            --initial-tool crop \
            --copy-command wl-copy \
            --output-filename "$SATTY_DIR/%Y-%m-%d_%H-%M-%S.png"
        ;;
    *)
        echo "Usage: $0 {direct|edit}"
        exit 1
        ;;
esac
