# Waybar

Gruvbox-themed Waybar for Hyprland.

## Files

- `config.jsonc` defines the bar, its modules and their formats.
- `style.css` holds the Gruvbox colours and per-module styling.

## Layout

- **Left:** Hyprland workspaces (1 to 5 always shown).
- **Center:** active window title, truncated at 50 characters.
- **Right:** audio, network, CPU, memory, clock, notification indicator and system tray.

## Behaviour

- Clicking the audio module opens `pavucontrol`.
- Clicking the clock toggles between the calendar tooltip format and a plain date.
- The notification icon talks to swaync.
- Left click toggles the notification panel, and right click toggles do-not-disturb.

## Dependencies

- `waybar` built with Hyprland support.
- FiraCode Nerd Font, which provides every icon and the font used in `style.css`.
- `pavucontrol` for the audio click action.
- `swaync`, which provides `swaync-client` for the notification module.

## Running

Waybar is started by its systemd user unit, `waybar.service`, which is enabled on this machine.
Hyprland's autostart does not launch it.
Restart it to apply config changes.

```sh
systemctl --user restart waybar.service
```

## Unused module definitions

`config.jsonc` still defines `temperature`, `battery`, `hyprland/mode` and `hyprland/scratchpad`.
None of them are listed in `modules-left`, `modules-center` or `modules-right`, so they do not appear.
Add a module name to one of those lists to enable it.
The temperature module reads `/sys/class/hwmon/hwmon2/temp1_input`, and that path may differ between machines.
