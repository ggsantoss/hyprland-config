#!/bin/zsh
# ~/.config/hypr/scripts/wallpaper_reload.sh

WALLPAPER="/home/gui/Downloads/Wallpaper/prana-system-error.3840x2160.mp4"

kill_wallpaper() {
    pkill mpvpaper
    pkill mpv  
}

start_wallpaper() {
    mpvpaper -o "loop no-audio" "*" "$WALLPAPER" &
}


is_running() {
    pgrep -x "mpvpaper" > /dev/null
}

if [[ "$1" == "menu" ]]; then
    options="Reiniciar\nParar\nIniciar\nAlternar"
    choice=$(echo -e "$options" | rofi -dmenu -p "Wallpaper" -i)
    
    case "$choice" in
        "Reiniciar")
            kill_wallpaper
            sleep 0.5
            start_wallpaper
            notify-send "Wallpaper" "Reiniciado!"
            ;;
        "Parar")
            kill_wallpaper
            notify-send "Wallpaper" "Parado!"
            ;;
        "Iniciar")
            start_wallpaper
            notify-send "Wallpaper" "Iniciado!"
            ;;
        "Alternar")
            if is_running; then
                kill_wallpaper
                notify-send "Wallpaper" "Parado!"
            else
                start_wallpaper
                notify-send "Wallpaper" "Iniciado!"
            fi
            ;;
    esac
    exit 0
fi

kill_wallpaper
sleep 0.5
start_wallpaper
notify-send "Wallpaper" "Reiniciado!"