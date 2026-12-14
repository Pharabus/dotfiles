#!/bin/zsh
# IP address of the default route's interface. macOS no longer exposes the Wi-Fi name without extra permissions.

iface=$(route -n get default 2>/dev/null | awk '/interface:/ { print $2 }')
ip=
[[ -n "$iface" ]] && ip=$(ipconfig getifaddr "$iface" 2>/dev/null)

if [[ -n "$ip" ]]; then
    sketchybar --set "$NAME" icon=$'' label="$ip"
else
    sketchybar --set "$NAME" icon=$'⚠' label="Disconnected"
fi
