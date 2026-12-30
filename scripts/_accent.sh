#!/bin/zsh
# troca a cor de acento em todo o desktop. uso: _accent.sh <hex sem #>
C=~/.config; new=${1:l}; old=$(<$C/hypr/accent.hex); [[ $new == $old ]] && exit 0
rgb() { printf '%d, %d, %d' 0x${1[1,2]} 0x${1[3,4]} 0x${1[5,6]} }
files=($C/hypr/config/settings.lua $C/waybar/style.css $C/wofi/*.css $C/dunst/dunstrc $C/kitty/kitty.conf)
sed -i "s/$old/$new/gI; s/$(rgb $old)/$(rgb $new)/g" $files
echo $new > $C/hypr/accent.hex
hyprctl reload >/dev/null; pkill -USR1 kitty
pkill waybar; (waybar >/dev/null 2>&1 &); pkill dunst; (dunst >/dev/null 2>&1 &)
