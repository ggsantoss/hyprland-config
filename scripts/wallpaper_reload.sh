#!/bin/zsh

WALLPAPER_DIR="/home/gui/.config/hypr/config/wallpapers"
CURRENT_WALLPAPER_FILE="/tmp/current_wallpaper.txt"
DEFAULT_WALLPAPER_FILE="/home/gui/.config/hypr/config/default_wallpaper.txt"
THUMBNAIL_DIR="/tmp/wofi_wallpaper_thumbs_v2"
DEBUG_LOG="/tmp/wallpaper_debug.log"

if [[ ! -s "$DEFAULT_WALLPAPER_FILE" ]]; then
    echo "$WALLPAPER_DIR/prana-system-error.3840x2160.mp4" > "$DEFAULT_WALLPAPER_FILE"
fi
DEFAULT_WALLPAPER=$(cat "$DEFAULT_WALLPAPER_FILE")

WOFI_APPS_CONFIG="$HOME/.config/wofi/wofi_menu.conf"
WOFI_WALLPAPER_CONFIG="$HOME/.config/wofi/wofi_wallpapers.conf"
WOFI_APPS_STYLE="$HOME/.config/wofi/apps_style.css"
WOFI_WALLPAPER_STYLE="$HOME/.config/wofi/wallpapers_style.css"

mkdir -p "$THUMBNAIL_DIR"

debug_log() {
    echo "[$(date '+%H:%M:%S')] $*" >> "$DEBUG_LOG"
}

kill_wallpaper() {
    pkill mpvpaper 2>/dev/null
    pkill mpv 2>/dev/null
}

start_wallpaper() {
    local wallpaper="$1"
    if [[ -z "$wallpaper" || ! -f "$wallpaper" ]]; then
        wallpaper="$DEFAULT_WALLPAPER"
    fi
    mpvpaper -o "loop no-audio hwdec=auto-safe cache=no" "*" "$wallpaper" &
    echo "$wallpaper" > "$CURRENT_WALLPAPER_FILE"
    echo "$wallpaper" > "$DEFAULT_WALLPAPER_FILE"
}

is_running() {
    pgrep -x "mpvpaper" > /dev/null
}

list_wallpapers() {
    find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname "*.mp4" -o -iname "*.webm" -o -iname "*.gif" -o -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" \) | sort
}

create_thumbnail() {
    local input_file="$1"
    local output_file="$2"

    if [[ -f "$output_file" && -s "$output_file" ]]; then
        return 0
    fi

    if [[ "$input_file" =~ \.(mp4|webm|mkv)$ ]]; then
        if command -v ffmpeg >/dev/null 2>&1; then
            ffmpeg -ss 00:00:03 -i "$input_file" \
                -vf "scale=320:180:force_original_aspect_ratio=increase,crop=320:180" \
                -vframes 1 -y "$output_file" -loglevel error 2>>"$DEBUG_LOG"
            [[ -f "$output_file" && -s "$output_file" ]] && return 0
        fi
    fi

    if command -v convert >/dev/null 2>&1; then
        convert "$input_file[0]" -resize 320x180^ -gravity center -extent 320x180 "$output_file" 2>>"$DEBUG_LOG"
        [[ -f "$output_file" && -s "$output_file" ]] && return 0
    fi

    debug_log "✗ Falha ao criar thumb para $(basename "$input_file")"
    return 1
}

show_wallpaper_menu() {
    debug_log "=== ABRINDO MENU DE WALLPAPERS ==="

    local wallpapers=()
    while IFS= read -r line; do
        [[ -n "$line" ]] && wallpapers+=("$line")
    done < <(list_wallpapers)

    if [[ ${#wallpapers[@]} -eq 0 ]]; then
        notify-send "Erro" "Nenhum wallpaper encontrado!"
        return 1
    fi

    for wallpaper in "${wallpapers[@]}"; do
        local filename=$(basename "$wallpaper")
        local thumb_file="$THUMBNAIL_DIR/${filename}.png"
        create_thumbnail "$wallpaper" "$thumb_file"
    done

    local menu_input=""
    for wallpaper in "${wallpapers[@]}"; do
        local filename=$(basename "$wallpaper")
        local thumb_file="$THUMBNAIL_DIR/${filename}.png"

        if [[ -f "$thumb_file" && -s "$thumb_file" ]]; then
            menu_input+="img:${thumb_file}:text:${filename}\n"
        else
            menu_input+="${filename}\n"
        fi
    done

    debug_log "Enviando ${#wallpapers[@]} entradas ao Wofi"

    local selected
    selected=$(printf "%b" "$menu_input" | wofi \
        --dmenu \
        --prompt "Selecione o Wallpaper" \
        --insensitive \
        -c "$WOFI_WALLPAPER_CONFIG" \
        -s "$WOFI_WALLPAPER_STYLE" \
        2>>"$DEBUG_LOG")

    debug_log "Selecionado: '$selected'"

    if [[ -z "$selected" ]]; then
        debug_log "Cancelado pelo usuário"
        return 1
    fi

    selected=$(echo "$selected" | sed -E 's/^img:.*:text://' | tr -d '\n\r\t' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

    local wallpaper_path=""
    for wallpaper in "${wallpapers[@]}"; do
        if [[ "$(basename "$wallpaper")" == "$selected" ]]; then
            wallpaper_path="$wallpaper"
            break
        fi
    done
    [[ -z "$wallpaper_path" ]] && wallpaper_path="$WALLPAPER_DIR/$selected"

    if [[ -f "$wallpaper_path" ]]; then
        kill_wallpaper
        sleep 0.3
        start_wallpaper "$wallpaper_path"
        notify-send "Wallpaper" "Trocado para: $selected"
        debug_log "✓ Wallpaper trocado: $wallpaper_path"
        return 0
    else
        notify-send "Erro" "Arquivo não encontrado: $selected"
        debug_log "✗ Não encontrado: $wallpaper_path"
        return 1
    fi
}

if [[ "$1" == "next" || "$1" == "prev" ]]; then
    wallpapers_list=("${(@f)$(list_wallpapers)}")
    (( ${#wallpapers_list[@]} )) || exit 0
    current=$(cat "$CURRENT_WALLPAPER_FILE" 2>/dev/null)
    idx=${wallpapers_list[(i)$current]}; (( idx > ${#wallpapers_list[@]} )) && idx=1
    [[ "$1" == "next" ]] && idx=$(( idx % ${#wallpapers_list[@]} + 1 )) || idx=$(( (idx + ${#wallpapers_list[@]} - 2) % ${#wallpapers_list[@]} + 1 ))
    kill_wallpaper; sleep 0.3
    start_wallpaper "${wallpapers_list[$idx]}"
    [[ "$2" == "quiet" ]] || notify-send -h string:x-dunst-stack-tag:wall -t 1500 "Wallpaper" "$(basename "${wallpapers_list[$idx]%%.*}")"
    exit 0
fi

if [[ "$1" == "select" ]]; then
    show_wallpaper_menu
    exit 0
fi

if [[ "$1" == "menu" ]]; then
    current=$(cat "$CURRENT_WALLPAPER_FILE" 2>/dev/null || echo "")
    current_name=$(basename "$current" 2>/dev/null || echo "Nenhum")

    menu_options=(
        "󰑓  Reiniciar"
        "󰓛  Parar"
        "󰐊  Iniciar"
        "󰔡  Alternar"
        "󰋩  Trocar Wallpaper"
        "󰒝  Aleatório"
        "󰒭  Próximo"
    )

    choice=$(printf "%s\n" "${menu_options[@]}" | wofi -c "$WOFI_APPS_CONFIG" -s "$WOFI_APPS_STYLE" --dmenu --prompt "${current_name%%.*}" -i)

    case "$choice" in
        *"Reiniciar")
            kill_wallpaper; sleep 0.3
            [[ -f "$CURRENT_WALLPAPER_FILE" ]] && start_wallpaper "$(cat "$CURRENT_WALLPAPER_FILE")" || start_wallpaper
            notify-send "Wallpaper" "Reiniciado!"
            ;;
        *"Parar")
            kill_wallpaper
            notify-send "Wallpaper" "Parado!"
            ;;
        *"Iniciar")
            [[ -f "$CURRENT_WALLPAPER_FILE" ]] && start_wallpaper "$(cat "$CURRENT_WALLPAPER_FILE")" || start_wallpaper
            notify-send "Wallpaper" "Iniciado!"
            ;;
        *"Alternar")
            if is_running; then
                kill_wallpaper
                notify-send "Wallpaper" "Parado!"
            else
                [[ -f "$CURRENT_WALLPAPER_FILE" ]] && start_wallpaper "$(cat "$CURRENT_WALLPAPER_FILE")" || start_wallpaper
                notify-send "Wallpaper" "Iniciado!"
            fi
            ;;
        *"Trocar Wallpaper")
            show_wallpaper_menu
            ;;
        *"Aleatório")
            wallpapers_list=()
            while IFS= read -r line; do [[ -n "$line" ]] && wallpapers_list+=("$line"); done < <(list_wallpapers)
            if [[ ${#wallpapers_list[@]} -gt 0 ]]; then
                random_wallpaper="${wallpapers_list[$(( RANDOM % ${#wallpapers_list[@]} ))]}"
                kill_wallpaper; sleep 0.3
                start_wallpaper "$random_wallpaper"
                notify-send "Wallpaper" "Aleatório: $(basename "$random_wallpaper")"
            fi
            ;;
        *"Próximo")
            wallpapers_list=()
            while IFS= read -r line; do [[ -n "$line" ]] && wallpapers_list+=("$line"); done < <(list_wallpapers)
            if [[ ${#wallpapers_list[@]} -gt 0 ]]; then
                current=$(cat "$CURRENT_WALLPAPER_FILE" 2>/dev/null)
                current_index=0
                for i in "${!wallpapers_list[@]}"; do
                    [[ "${wallpapers_list[$i]}" == "$current" ]] && { current_index=$i; break; }
                done
                next_index=$(( (current_index + 1) % ${#wallpapers_list[@]} ))
                next_wallpaper="${wallpapers_list[$next_index]}"
                kill_wallpaper; sleep 0.3
                start_wallpaper "$next_wallpaper"
                notify-send "Wallpaper" "Próximo: $(basename "$next_wallpaper")"
            fi
            ;;
    esac
    exit 0
fi

kill_wallpaper
sleep 0.3
[[ -f "$CURRENT_WALLPAPER_FILE" ]] && start_wallpaper "$(cat "$CURRENT_WALLPAPER_FILE")" || start_wallpaper
notify-send "Wallpaper" "Recarregado!"