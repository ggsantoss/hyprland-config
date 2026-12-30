#!/bin/zsh
# SUPER+ALT+Right (-n) / Left (-p)
[[ $1 == -p ]] && exec ~/.config/hypr/scripts/wallpaper_reload.sh prev || exec ~/.config/hypr/scripts/wallpaper_reload.sh next
