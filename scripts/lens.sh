#!/usr/bin/env bash
set -euo pipefail

TMP_IMG="/tmp/lens_search.png"
KEY_FILE="$HOME/.config/imgbb_key"

# Drag to select region (Esc cancels cleanly)
geom=$(slurp) || exit 0
[[ -n "$geom" ]] || exit 0

grim -g "$geom" "$TMP_IMG"
wl-copy < "$TMP_IMG"

if [[ ! -r "$KEY_FILE" ]]; then
    notify-send -u normal "Google Lens" "Missing ~/.config/imgbb_key — image copied, press Ctrl+V in Lens"
    xdg-open "https://lens.google.com/" >/dev/null 2>&1 &
    exit 0
fi

# Strip any accidental spaces/newlines from the key file
API_KEY=$(tr -d '[:space:]' < "$KEY_FILE")
notify-send -t 3000 "Google Lens" "Uploading selection..."

resp=$(curl -s --max-time 20 \
    -F "key=$API_KEY" \
    -F "expiration=60" \
    -F "image=@$TMP_IMG" \
    "https://api.imgbb.com/1/upload" || true)

lens_url=$(printf '%s' "$resp" | python3 -c "import sys, json, urllib.parse; d=json.load(sys.stdin); assert d.get('success'); print('https://lens.google.com/uploadbyurl?url=' + urllib.parse.quote(d['data']['url'], safe=''))" 2>/dev/null || true)

if [[ -n "$lens_url" ]]; then
    xdg-open "$lens_url" >/dev/null 2>&1 &
else
    notify-send -u normal "Google Lens" "Upload failed — image copied, press Ctrl+V in Lens"
    xdg-open "https://lens.google.com/" >/dev/null 2>&1 &
fi
