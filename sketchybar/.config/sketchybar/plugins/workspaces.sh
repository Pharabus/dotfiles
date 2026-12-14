#!/bin/zsh
# Update the workspace items from AeroSpace.
# A workspace shows its project name when it holds a kitty window (tmux sets the title to the session
# name), "general" for workspace 1, and the app name otherwise. Empty unfocused workspaces are hidden.

YELLOW=0xffd79921
DARK=0xff282828
BG1=0xff3c3836
GRAY=0xff928374

focused=$(aerospace list-workspaces --focused 2>/dev/null)
[[ -n "$focused" ]] || exit 0

args=()
for i in 1 2 3 4 5 6 7 8 9 10 S Z; do
    count=0
    label=
    while IFS= read -r line; do
        [[ -n "$line" ]] || continue
        count=$((count + 1))
        fields=("${(@ps:\t:)line}")
        if [[ "${fields[1]}" == net.kovidgoyal.kitty ]]; then
            label="${fields[3]}"
        elif [[ -z "$label" ]]; then
            label="${fields[2]}"
        fi
    done < <(aerospace list-windows --workspace $i --format '%{app-bundle-id}%{tab}%{app-name}%{tab}%{window-title}' 2>/dev/null)

    [[ $i == 1 ]] && label=general
    [[ $i == S ]] && label=scratch
    [[ $i == Z ]] && label=zoom
    (( ${#label} > 18 )) && label="${label[1,17]}…"
    text="$i"
    [[ -n "$label" ]] && text="$i $label"

    if [[ "$i" == "$focused" ]]; then
        args+=(--set space.$i drawing=on label="$text" label.color=$DARK background.color=$YELLOW)
    elif (( count > 0 )) || [[ $i == 1 ]]; then
        args+=(--set space.$i drawing=on label="$text" label.color=$GRAY background.color=$BG1)
    else
        args+=(--set space.$i drawing=off)
    fi
done

sketchybar "${args[@]}"
