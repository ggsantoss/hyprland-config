#!/bin/zsh
# SUPER+SHIFT+X: densidade da barra (compacta / confortável)
cfg=~/.config/waybar/config
sel=$(printf 'Compacta\nConfortável' | wofi -c ~/.config/wofi/wofi_power.conf -s ~/.config/wofi/apps_style.css --dmenu -i --prompt "Barra")
case $sel in Compacta) h=26;; Confortável) h=34;; *) exit 0;; esac
sed -i "s/\"height\": [0-9]*/\"height\": $h/" $cfg; pkill waybar; (waybar >/dev/null 2>&1 &)
