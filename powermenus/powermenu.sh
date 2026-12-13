#!/usr/bin/env bash

theme="/mnt/My_Data/Customisations/Rofi_themes/powermenus/style.rasi"
rofi_cmd=(rofi -dmenu -no-custom -no-config -theme "$theme")

# Zero-fork uptime formatting matching `uptime -p`
read -r up _ < /proc/uptime
up=${up%.*}
days=$((up / 86400))
hours=$(((up % 86400) / 3600))
mins=$(((up % 3600) / 60))

uptime=""
if ((days > 0)); then
    uptime+="$days day"
    ((days > 1)) && uptime+="s"
    uptime+=", "
fi
if ((hours > 0)); then
    uptime+="$hours hour"
    ((hours > 1)) && uptime+="s"
    uptime+=", "
fi
uptime+="$mins minute"
((mins != 1)) && uptime+="s"

lock=$'\uf023'      # 
suspend=$'\uf186'   # 
logout=$'\uf08b'    # 
reboot=$'\uf021'    # 
shutdown=$'\uf011'  # 
yes=$'\uf00c'       # 
no=$'\uf00d'        # 

lock_session() {
    if ! pidof -q hyprlock; then
        hyprlock --immediate-render &
        sleep 0.2
    fi
}

confirm_exit() {
    local choice
    choice="$(printf '%s\n' "$yes" "$no" | "${rofi_cmd[@]}" \
        -mesg "Are you sure you want to $1?" \
        -u 0 \
        -theme-str '
            mainbox { children: [ "dummy-top", "message", "listview", "dummy-bottom" ]; }
            listview { columns: 2; margin: 0px 41.8%; }
            element { padding: 44px 4px 44px 0px; }
            message { margin: 0px; padding: 0px; border: 0px; background-color: transparent; text-color: @fg-primary; }
            textbox { font: "Inter 22"; }
        ')"
    [[ "$choice" == "$yes" ]]
}

chosen="$(printf '%s\n' "$lock" "$suspend" "$logout" "$reboot" "$shutdown" | \
    "${rofi_cmd[@]}" \
        -p "Goodbye ${USER}" \
        -mesg "Uptime: ${uptime}" \
        -u 3,4)"

[[ -z "$chosen" ]] && exit 0

case "$chosen" in
    "$lock")
        lock_session
        ;;
    "$suspend")
        confirm_exit "suspend" || exit 0
        playerctl -a pause 2>/dev/null
        lock_session
        systemctl suspend
        ;;
    "$logout")
        confirm_exit "logout" || exit 0
        exec niri msg action quit --skip-confirmation
        ;;
    "$reboot")
        confirm_exit "restart" || exit 0
        exec systemctl reboot
        ;;
    "$shutdown")
        confirm_exit "shutdown" || exit 0
        exec systemctl poweroff
        ;;
esac
