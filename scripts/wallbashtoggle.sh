#!/bin/zsh
# SUPER+SHIFT+R: modo leve (tira blur e sombra, mantém o resto)
f=/tmp/hypr_light
if [[ -e $f ]]; then rm $f; hyprctl reload >/dev/null; notify-send "Modo leve" "desligado"
else touch $f; hyprctl eval 'hl.config({decoration={blur={enabled=false}, shadow={enabled=false}}})' >/dev/null; notify-send "Modo leve" "ligado"; fi
