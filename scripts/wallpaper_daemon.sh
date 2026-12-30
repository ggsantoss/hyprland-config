#!/bin/zsh
# Troca o wallpaper a cada 30 min. (A pausa em tela cheia com SIGSTOP foi removida: deixava a tela preta.)
while sleep 1800; do ~/.config/hypr/scripts/wallpaper_reload.sh next quiet; done
