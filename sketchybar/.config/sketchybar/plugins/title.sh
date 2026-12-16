#!/bin/zsh
# Title of the focused window, truncated like waybar's hyprland/window module.
# Docked on the Dell it sits in the centre. Undocked, the centre of the built-in display is behind the
# notch, so the title moves to the left, after the workspaces, and is shortened to end before the notch
# (hidden when there is no room). 'dell' is the same pattern as in aerospace.toml.

NOTCH_LEFT=640  # the notch starts at x=663 on the 14-inch built-in display, minus a margin
CHAR_WIDTH=9    # points per character of the label font, rounded up
PADDING=20      # label padding on both sides

if aerospace list-monitors --format '%{monitor-name}' 2>/dev/null | grep -qi dell; then
    position=center
    max=50
else
    position=left
    x0=$(sketchybar --query "$NAME" | /usr/bin/python3 -c \
        "import json,sys; print(int(next(iter(json.load(sys.stdin)['bounding_rects'].values()))['origin'][0]))" 2>/dev/null)
    max=$(( (NOTCH_LEFT - ${x0:-0} - PADDING) / CHAR_WIDTH ))
fi

title=$(aerospace list-windows --focused --format '%{window-title}' 2>/dev/null)
[[ -n "$title" ]] || title="${INFO:-}"

if (( max < 8 )); then
    sketchybar --set "$NAME" position=$position drawing=off
    exit 0
fi
(( ${#title} > max )) && title="${title[1,max-1]}…"

sketchybar --set "$NAME" position=$position drawing=on label="$title"
