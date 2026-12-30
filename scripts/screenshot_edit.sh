#!/bin/sh
# Seleciona uma área e abre no editor (swappy), que salva em ~/Imagens e copia.
mkdir -p ~/Imagens
command -v swappy >/dev/null || { notify-send "Captura" "Instale o swappy: sudo pacman -S swappy"; exit 1; }
grim -g "$(slurp)" - | swappy -f - -o ~/Imagens/$(date +%Y-%m-%d_%H-%M-%S).png
