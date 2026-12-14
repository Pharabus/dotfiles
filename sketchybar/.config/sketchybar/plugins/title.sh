#!/bin/zsh
# Title of the focused window, truncated like waybar's hyprland/window module.
# Docked on the Dell it sits in the centre. Undocked, the centre of the built-in display is behind the
# notch, so the title moves to the left, after the workspaces. 'dell' is the same pattern as in aerospace.toml.

if aerospace list-monitors --format '%{monitor-name}' 2>/dev/null | grep -qi dell; then
    position=center
else
    position=left
fi

title=$(aerospace list-windows --focused --format '%{window-title}' 2>/dev/null)
[[ -n "$title" ]] || title="${INFO:-}"
(( ${#title} > 50 )) && title="${title[1,49]}…"

sketchybar --set "$NAME" position=$position label="$title"
