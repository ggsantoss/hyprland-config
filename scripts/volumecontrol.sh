#!/bin/zsh
# uso: volumecontrol.sh -o|-i  d|i|m   (-o saída, -i microfone; d diminui, i aumenta, m mudo)
case $1 in -o) T=@DEFAULT_AUDIO_SINK@; N=Volume;; -i) T=@DEFAULT_AUDIO_SOURCE@; N=Microfone;; *) exit 1;; esac
case $2 in
  i) wpctl set-volume -l 1.0 $T 5%+ ;;
  d) wpctl set-volume $T 5%- ;;
  m) wpctl set-mute $T toggle ;;
esac
out=$(wpctl get-volume $T); vol=$(printf '%.0f' $(( $(awk '{print $2}' <<<$out) * 100 )))
if [[ $out == *MUTED* ]]; then notify-send -h string:x-dunst-stack-tag:vol -t 1200 "$N" "Mudo"
else notify-send -h string:x-dunst-stack-tag:vol -h int:value:$vol -t 1200 "$N" "${vol}%"; fi
