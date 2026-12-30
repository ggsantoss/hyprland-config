#!/bin/sh
# Se o Discord já roda, traz a janela pra workspace atual; senão abre.
a=$(hyprctl clients -j | jq -r '[.[]|select(.class|test("discord";"i"))][0].address // empty')
if [ -n "$a" ]; then
  w=$(hyprctl activeworkspace -j | jq -r .id)
  hyprctl dispatch "hl.dsp.window.move({ workspace = \"$w\", window = \"address:$a\" })" >/dev/null
  hyprctl dispatch "hl.dsp.focus({ window = \"address:$a\" })" >/dev/null
else
  exec /usr/bin/discord "$@"
fi
