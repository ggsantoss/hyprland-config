#!/bin/zsh
# SUPER+SHIFT+F: fixa a janela em todos os workspaces (torna flutuante se preciso)
j=$(hyprctl activewindow -j); [[ -z $(jq -r .class <<<$j) ]] && exit 0
[[ $(jq -r .floating <<<$j) == false ]] && hyprctl dispatch 'hl.dsp.window.float({ action = "toggle" })' >/dev/null
hyprctl dispatch 'hl.dsp.window.pin()' >/dev/null
[[ $(hyprctl activewindow -j | jq -r .pinned) == true ]] && s="fixada" || s="solta"
notify-send -h string:x-dunst-stack-tag:pin -t 1200 "Janela" "$s"
