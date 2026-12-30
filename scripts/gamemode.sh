#!/bin/zsh
# SUPER+ALT+G: liga/desliga o modo jogo (sem animação, blur, sombra, gaps e bordas)
f=/tmp/hypr_gamemode
if [[ -e $f ]]; then rm $f; hyprctl reload >/dev/null; notify-send "Game mode" "desligado"
else touch $f
  hyprctl eval 'hl.config({animations={enabled=false}, decoration={blur={enabled=false}, shadow={enabled=false}, rounding=0}, general={gaps_in=0, gaps_out=0, border_size=1}})' >/dev/null
  notify-send "Game mode" "ligado"; fi
