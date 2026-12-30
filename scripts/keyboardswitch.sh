#!/bin/zsh
hyprctl switchxkblayout all next >/dev/null
l=$(hyprctl devices -j | jq -r '[.keyboards[]|select(.main)][0].active_keymap // "?"')
notify-send -h string:x-dunst-stack-tag:kb -t 1200 "Teclado" "$l"
