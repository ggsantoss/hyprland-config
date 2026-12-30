#!/bin/zsh
# nº de notificações no histórico do dunst; tooltip = última
n=$(dunstctl count history); last=$(dunstctl history | jq -r '.data[0][0].summary.data // "Sem notificações"' | sed 's/"/\\"/g')
cls=$([[ $n -gt 0 ]] && echo has || echo none)
printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' "$n" "$last" "$cls"
