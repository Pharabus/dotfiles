#!/bin/zsh
# Same timezone as the waybar clock.

sketchybar --set "$NAME" label="$(TZ=America/Toronto date '+%a %b %d  %H:%M')"
