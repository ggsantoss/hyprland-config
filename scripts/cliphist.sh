#!/bin/zsh
# SUPER+SHIFT+V -> escolhe um item do historico e apaga
cliphist list | wofi --dmenu --prompt "Apagar do Historico" -i | cliphist delete
