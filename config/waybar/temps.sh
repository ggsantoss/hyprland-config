#!/bin/sh
# Uso da GPU na barra; temperaturas e ventoinha só no tooltip.
u=$(cat /sys/class/drm/card1/device/gpu_busy_percent)
t=$(sensors 2>/dev/null)
cpu=$(echo "$t" | awk '/Tctl/{print $2}')
gpu=$(echo "$t" | awk '/junction/{print $2}')
fan=$(echo "$t" | awk '/^fan1/{print $2}')
printf '{"text":"%s","tooltip":"CPU  %s\\nGPU  %s\\nFan  %s RPM"}\n' "$u" "$cpu" "$gpu" "${fan:-0}"
