#!/bin/zsh
# Total CPU use as a percentage of all cores.

usage=$(ps -A -o %cpu | awk -v n="$(sysctl -n hw.logicalcpu)" 'NR > 1 { s += $1 } END { u = s / n; if (u > 100) u = 100; printf "%d", u }')

sketchybar --set "$NAME" label="${usage}%"
