#!/bin/zsh
# SUPER+SHIFT+T: escolhe a cor de acento. (wbarconfgen.sh n|p, nos SUPER+ALT+Up/Down, percorre a lista)
typeset -A P; P=(Sálvia 8fa088 Pedra a89f91 Argila b08f84 Ardósia 8a97a3 Névoa 9a93a8 Aço b0b0b0)
names=(Sálvia Pedra Argila Ardósia Névoa Aço)
sel=$(printf '%s\n' $names | wofi -c ~/.config/wofi/wofi_power.conf -s ~/.config/wofi/apps_style.css --dmenu -i --prompt "Acento")
[[ -n $sel ]] && ~/.config/hypr/scripts/_accent.sh ${P[$sel]}
