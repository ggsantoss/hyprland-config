#!/bin/zsh
# SUPER+Backspace: menu de energia
C=~/.config/wofi; W=(wofi -c $C/wofi_power.conf -s $C/apps_style.css --dmenu -i)
lock() { if command -v hyprlock >/dev/null; then hyprlock; elif command -v swaylock >/dev/null; then swaylock; else notify-send "Bloqueio" "Instale hyprlock"; fi }
ask() { [[ $(printf 'Não\nSim' | $W --prompt "$1?") == Sim ]] }
sel=$(printf '󰌾  Bloquear\n󰍃  Sair\n󰤄  Suspender\n󰜉  Reiniciar\n󰐥  Desligar' | $W --prompt "Energia")
case $sel in
  *Bloquear)  lock ;;
  *Sair)      ask "Sair da sessão" && hyprctl dispatch 'hl.dsp.exit()' ;;
  *Suspender) systemctl suspend ;;
  *Reiniciar) ask "Reiniciar" && systemctl reboot ;;
  *Desligar)  ask "Desligar" && systemctl poweroff ;;
esac
