#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
    DRY_RUN=true
fi

APPS_DIR="$HOME/.local/share/applications"
APPLICATIONS_DIR="$HOME/Applications"

# Give appimagelauncherd a moment to finish writing updated files
if [[ "$DRY_RUN" == false ]]; then
    sleep 2
fi

declare -A seen_app
declare -A kept_exec

# List appimagekit_*.desktop files sorted newest-first
mapfile -t desktop_files < <(
    find "$APPS_DIR" -maxdepth 1 -name 'appimagekit_*.desktop' -printf '%T@ %p\n' 2>/dev/null \
        | sort -rn \
        | cut -d' ' -f2-
)

for desktop in "${desktop_files[@]}"; do
    [[ -f "$desktop" ]] || continue

    # Prefer X-AppImage-Old-Name; fallback to first Name= with trailing "(version)" stripped
    app_name=$(grep -m1 '^X-AppImage-Old-Name=' "$desktop" | cut -d'=' -f2- || true)
    if [[ -z "$app_name" ]]; then
        app_name=$(grep -m1 '^Name=' "$desktop" | cut -d'=' -f2- | sed 's/ ([^)]*)$//' || true)
    fi

    try_exec=$(grep -m1 '^TryExec=' "$desktop" | cut -d'=' -f2- || true)
    [[ -n "$app_name" && -n "$try_exec" ]] || continue

    if [[ -z "${seen_app[$app_name]:-}" ]]; then
        seen_app["$app_name"]=1
        kept_exec["$app_name"]="$try_exec"
        if [[ "$DRY_RUN" == true ]]; then
            echo "[KEEP]   $app_name -> $try_exec"
        fi
    else
        # Never delete if it points to the exact same file we are keeping
        if [[ "$try_exec" == "${kept_exec[$app_name]}" ]]; then
            continue
        fi

        if [[ "$DRY_RUN" == true ]]; then
            echo "[REMOVE] $app_name -> $try_exec (and $desktop)"
        else
            if [[ -f "$try_exec" && "$try_exec" == "$APPLICATIONS_DIR/"*.AppImage ]]; then
                rm -f -- "$try_exec"
            fi
            rm -f -- "$desktop"
            if command -v update-desktop-database >/dev/null 2>&1; then
                update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
            fi
            if command -v notify-send >/dev/null 2>&1; then
                notify-send "AppImage Cleanup" "Removed old version of $app_name"
            fi
        fi
    fi
done
