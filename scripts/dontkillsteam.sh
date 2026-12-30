#!/bin/zsh
# ALT+F4: Steam vai para o scratchpad em vez de fechar; o resto fecha normal
if [[ $(hyprctl activewindow -j | jq -r .class) == steam ]]; then
  hyprctl dispatch 'hl.dsp.window.move({ workspace = "special:steam", follow = false })' >/dev/null
else hyprctl dispatch 'hl.dsp.window.close()' >/dev/null; fi
