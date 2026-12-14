#!/bin/zsh

settings=$(osascript -e 'set s to get volume settings' -e '(output volume of s as text) & " " & (output muted of s as text)')
volume=${settings%% *}
muted=${settings##* }

if [[ "$muted" == true || "$volume" == 0 ]]; then
    sketchybar --set "$NAME" icon=$'' label="muted"
else
    sketchybar --set "$NAME" icon=$'' label="${volume}%"
fi
