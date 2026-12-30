#!/bin/sh
# Terminal estilo "dropdown": abre na 1ª vez, depois só mostra/esconde.
if ! hyprctl clients -j | jq -e '.[]|select(.class=="dropterm")' >/dev/null; then
  kitty --class dropterm --config ~/.config/kitty/dropterm.conf &
  sleep 0.8
  hyprctl monitors -j | jq -e ".[]|select(.specialWorkspace.name==\"special:dropdown\")" >/dev/null && exit 0
fi
hyprctl dispatch 'hl.dsp.workspace.toggle_special("dropdown")' >/dev/null
