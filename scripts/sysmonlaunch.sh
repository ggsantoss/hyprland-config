#!/bin/zsh
# CTRL+SHIFT+Esc: abre/fecha o btop numa janela flutuante
pgrep -f 'kitty --class sysmon' >/dev/null && pkill -f 'kitty --class sysmon' || kitty --class sysmon -e btop &
