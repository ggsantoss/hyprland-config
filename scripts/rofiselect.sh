#!/bin/zsh
# SUPER+SHIFT+A: layout do launcher de apps (lista ou grade)
f=~/.config/wofi/wofi_apps.conf
sel=$(printf 'Lista\nGrade' | wofi -c ~/.config/wofi/wofi_power.conf -s ~/.config/wofi/apps_style.css --dmenu -i --prompt "Launcher")
case $sel in Lista) sed -i 's/^columns=.*/columns=1/;s/^width=.*/width=520px/' $f;; Grade) sed -i 's/^columns=.*/columns=3/;s/^width=.*/width=760px/' $f;; esac
