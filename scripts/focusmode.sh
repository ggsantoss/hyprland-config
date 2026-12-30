#!/bin/sh
# Modo foco: pausa notificações e esconde a waybar.
f=/tmp/hypr_focusmode
if [ -e "$f" ]; then
  rm "$f"; dunstctl set-paused false; pkill -SIGUSR1 waybar
  notify-send -t 1500 "Modo foco" "Desligado"
else
  notify-send -t 1200 "Modo foco" "Ligado: notificações pausadas"; sleep 1.3
  touch "$f"; dunstctl set-paused true; pkill -SIGUSR1 waybar
fi
