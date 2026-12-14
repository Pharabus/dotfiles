#!/bin/zsh
# Memory in use, as 100 minus the system-wide free percentage.

used=$(memory_pressure | awk '/free percentage/ { print 100 - $5 }')

sketchybar --set "$NAME" label="${used}%"
