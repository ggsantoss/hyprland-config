#!/bin/zsh
# SUPER+A (d) apps | SUPER+Tab (w) janelas | SUPER+SHIFT+E (f) arquivos  -- agora em wofi
C=~/.config/wofi
case $1 in
  d) wofi --show drun -s $C/apps_style.css -c $C/wofi_apps.conf ;;
  w) sel=$(hyprctl clients -j | jq -r '.[]|select(.mapped)|"\(.address)\t\(.workspace.name)  \(.class)  \(.title[0:60])"' \
        | cut -f1,2 | wofi -c $C/wofi_menu.conf -s $C/apps_style.css --dmenu -i --prompt "Janelas" --pre-display-cmd "echo '%s' | cut -f2" )
     [[ -n $sel ]] && hyprctl dispatch "hl.dsp.focus({ window = \"address:${sel%%$'\t'*}\" })" ;;
  f) sel=$(find ~ -maxdepth 3 -not -path '*/.*' -not -path '*/node_modules*' 2>/dev/null | sed "s|^$HOME/||" \
        | wofi -c $C/wofi_apps.conf -s $C/apps_style.css --dmenu -i --prompt "Arquivos")
     [[ -n $sel ]] && xdg-open "$HOME/$sel" ;;
esac
