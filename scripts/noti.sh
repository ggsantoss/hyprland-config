#!/bin/zsh

choice=$(
    {
        echo "🗑️ Clear notifications"
        dunstctl history | jq -r '.data[][] | "\(.summary.data): \(.body.data)"'
    } | wofi --dmenu -p "Notificações" \
        --style ~/.config/wofi/notifications_style.css \
        --conf ~/.config/wofi/notifications.conf
)

if [ -n "$choice" ]; then
    if [[ "$choice" == "🗑️  Clear notifications" ]]; then
        dunstctl history-clear
        notify-send "Notificações" "Histórico limpo"
    else
        echo "$choice" | wl-copy
    fi
fi