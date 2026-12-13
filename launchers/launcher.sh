#!/usr/bin/env bash

dir="/mnt/My_Data/Customisations/Rofi_themes/launchers"
theme="style"

rofi_args=(
    -show drun
    -no-config
    -theme "${dir}/${theme}.rasi"
    -x11  # Comment out this line for native Wayland layer-shell (540px, no focus watcher)
)

# 1. Wayland layer-shell: 540px from style.rasi, native click-outside exit, zero extra processes
if [[ " ${rofi_args[*]} " != *" -x11 "* ]]; then
    exec rofi "${rofi_args[@]}"
fi

# 2. X11 / XWayland: 675px @ 120 DPI + single-shell Niri focus watcher
rofi_args+=(
    -normal-window
    -dpi 120
    -theme-str 'window { width: 675px; }'
)

exec {fd}< <(niri msg --json event-stream 2>/dev/null)
STREAM_PID=$!

rofi "${rofi_args[@]}" &
ROFI_PID=$!

trap 'exec {fd}<&-; kill "$STREAM_PID" 2>/dev/null' EXIT
trap 'kill "$ROFI_PID" 2>/dev/null; exit 130' INT TERM

rofi_id=""
while IFS= read -r line <&"$fd"; do
    if [[ -z "$rofi_id" ]]; then
        case "$line" in
            *'"WindowOpenedOrChanged"'*'"app_id":"'[Rr]'ofi"'*)
                [[ "$line" =~ [\{,]\"id\":([0-9]+) ]] && rofi_id="${BASH_REMATCH[1]}"
                ;;
        esac
    else
        case "$line" in
            *'"WindowFocusChanged"'*)
                if [[ "$line" != *"{\"id\":${rofi_id}}"* ]]; then
                    kill "$ROFI_PID" 2>/dev/null
                    break
                fi
                ;;
            *'"WindowClosed"'*"{\"id\":${rofi_id}}"*)
                break
                ;;
        esac
    fi
    kill -0 "$ROFI_PID" 2>/dev/null || break
done

wait "$ROFI_PID" 2>/dev/null
