#!/bin/zsh
# SUPER+ALT+A: animações ligadas/desligadas (até o próximo reload)
sel=$(printf 'Ligadas\nDesligadas' | wofi -c ~/.config/wofi/wofi_power.conf -s ~/.config/wofi/apps_style.css --dmenu -i --prompt "Animações")
case $sel in Ligadas) v=true;; Desligadas) v=false;; *) exit 0;; esac
hyprctl eval "hl.config({animations={enabled=$v}})" >/dev/null
