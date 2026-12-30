#!/bin/zsh
# SUPER+ALT+Up (n) / Down (p): próxima/anterior cor de acento
cols=(8fa088 a89f91 b08f84 8a97a3 9a93a8 b0b0b0); cur=$(<~/.config/hypr/accent.hex); i=${cols[(i)$cur]}
[[ $1 == n ]] && i=$(( i % $#cols + 1 )) || i=$(( (i + $#cols - 2) % $#cols + 1 ))
~/.config/hypr/scripts/_accent.sh ${cols[$i]}
