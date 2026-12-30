#!/bin/zsh
# uso: brightnesscontrol.sh i|d  (precisa de brightnessctl e de um backlight; monitores externos não têm)
if ! command -v brightnessctl >/dev/null || [[ -z $(ls /sys/class/backlight 2>/dev/null) ]]; then
  notify-send -h string:x-dunst-stack-tag:bri -t 1500 "Brilho" "Sem backlight (monitor externo)"; exit 0
fi
[[ $1 == i ]] && brightnessctl -q set 5%+ || brightnessctl -q set 5%-
p=$(( $(brightnessctl g) * 100 / $(brightnessctl m) ))
notify-send -h string:x-dunst-stack-tag:bri -h int:value:$p -t 1200 "Brilho" "${p}%"
