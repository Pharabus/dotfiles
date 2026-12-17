# dotfiles

My configuration files for an Arch Linux desktop running Hyprland, and for a Mac running AeroSpace and SketchyBar.
Each top-level directory is a [GNU Stow](https://www.gnu.org/software/stow/) package that mirrors the layout of `$HOME`.

## Packages

| Package | Installs to | Notes |
|---|---|---|
| `aerospace` | `~/.config/aerospace`, `~/.local/bin` | macOS only. AeroSpace tiling config, general workspace rules and `aerospace-project` (project per workspace). |
| `bin` | `~/.local/bin` | `tmux-sessionizer`, the project picker for tmux. |
| `git` | `~/.gitconfig`, `~/.config/git/ignore` | Identity and global ignore. |
| `hypr` | `~/.config/hypr`, `~/.local/bin` | Linux only. Hyprland (Lua config), hypridle, hyprlock, hyprpaper, wallpapers and `hypr-project` (project per workspace). |
| `kitty` | `~/.config/kitty` | Terminal, FiraCode Nerd Font. |
| `nvim` | `~/.config/nvim` | Neovim using the built-in `vim.pack` plugin manager. |
| `rofi` | `~/.config/rofi` | Linux only. Launcher, gruvbox-dark-hard system theme. |
| `sketchybar` | `~/.config/sketchybar` | macOS only. Status bar with the same gruvbox look as waybar. |
| `systemd` | `~/.config/systemd/user` | Linux only. User units that run tmux at boot and save its sessions. |
| `tmux` | `~/.tmux.conf` | Gruvbox theme, resurrect and continuum. |
| `waybar` | `~/.config/waybar` | Linux only. Status bar, gruvbox theme. |
| `zshrc` | `~/.zshrc` | oh-my-zsh with autosuggestions and syntax highlighting. |

## Install

Clone the repo into `~/dotfiles` and stow the packages you want.

```sh
git clone https://github.com/pharabus/dotfiles ~/dotfiles
cd ~/dotfiles
```

On Arch Linux:

```sh
stow -t ~ bin git hypr kitty nvim rofi systemd tmux waybar zshrc
```

On macOS:

```sh
stow -t ~ aerospace bin git kitty nvim sketchybar tmux zshrc
```

Stow refuses to overwrite existing files, so move any existing config out of the way first.

## Dependencies

- Hyprland 0.55 or newer, because the config is native Lua.
- Neovim with `vim.pack` support (0.12 or newer).
- `hyprpaper`, `hypridle`, `hyprlock`, `waybar`, `rofi`, `swaync` and `kitty`.
- [tpm](https://github.com/tmux-plugins/tpm) cloned to `~/.tmux/plugins/tpm`, then press `prefix + I` in tmux to install the plugins.
- [oh-my-zsh](https://ohmyz.sh/) with the `zsh-completions`, `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins.
- FiraCode Nerd Font.
- `fzf` for `tmux-sessionizer`.
- `rofi` and Python 3 for `hypr-project` (Linux and Hyprland only).
- On macOS, install the window manager and bar with Homebrew.
  - `brew install --cask nikitabobko/tap/aerospace`
  - `brew install felixkratz/formulae/sketchybar felixkratz/formulae/borders`
  - `brew services start sketchybar`
  - AeroSpace needs Accessibility permission in System Settings > Privacy & Security.
  - Hide the macOS menu bar (Control Center > "Automatically hide and show the menu bar") so SketchyBar replaces it.

## tmux at boot

The `systemd` package starts a detached tmux server at login and saves sessions every 15 minutes, even with no client attached.
Enable it once per machine.

```sh
loginctl enable-linger "$USER"
systemctl --user daemon-reload
systemctl --user enable --now tmux.service tmux-resurrect-save.timer
```

## Not tracked

- Machine-specific or installer-written files such as `mimeapps.list`.
- Project services such as the air quality logger unit.
- Agent files such as `CLAUDE.md`, which are listed in `.gitignore`.

## Projects

`tmux-sessionizer` opens or switches to a tmux session for a project directory, picked with fzf.
It is bound to `prefix + f` in tmux.
The project roots default to `~/source/repos` and `~/source/Projects`.
Override them per machine with `TMUX_SESSIONIZER_ROOTS` (colon separated) in `~/.zshrc.local`.

On Hyprland, `SUPER + SHIFT + P` runs `hypr-project`.
It lists the same projects in rofi and then does one of two things.
If a kitty window for that project exists, it focuses it.
Otherwise it opens a kitty running `tmux-sessionizer` on the current workspace, or the first empty one, and labels the workspace with the project name in waybar.
tmux sets each kitty window's title to its session name, which is how `hypr-project` finds the window.

On macOS, `Alt + Shift + P` runs `aerospace-project`.
It behaves like `hypr-project`, except that the picker is a floating kitty window running fzf instead of rofi.
Projects use workspaces 2 to 10, because workspace 1 is the general workspace.
SketchyBar labels each workspace with the project name, found from the kitty window title.

## General workspace (macOS)

Workspace 1 holds general apps such as Slack and Chrome.
`aerospace.toml` opens them at login (`after-startup-command`) and keeps their windows on workspace 1 (`on-window-detected`).
Edit those two lists to change which apps live there.
Find an app's id with `mdls -name kMDItemCFBundleIdentifier -raw /Applications/<App>.app`.
Apps that should not be tiled, such as Zoom, have a `layout floating` rule in the same file.

## Displays (macOS)

Docked, the Dell is the only display in use.
`aerospace.toml` pins every workspace to a monitor matching `dell`, so the MacBook screen stays empty even with the lid open.
Undocked, no monitor matches and the workspaces fall back to the built-in display.
Edit the pattern in `[workspace-to-monitor-force-assignment]` and in `sketchybar/.config/sketchybar/plugins/title.sh` if the monitor changes (`aerospace list-monitors` shows the names).

SketchyBar draws on the main display only.
Docked, set the Dell as the main display in System Settings > Displays > Arrange, by dragging the white menu bar onto it.
Undocked, the built-in display becomes main again by itself.
The built-in display has a notch in the middle of the bar, so the window title moves from the centre to the left when no Dell is connected.
It is also shortened to end before the notch, and hidden when the workspaces leave no room.

## Zoom workspace (macOS)

Workspace `Z` is pinned to the MacBook screen while docked, and every Zoom window floats there.
You work on the Dell while the call stays on the MacBook screen.
Undocked, `Z` falls back to the only screen.
`Alt + Z` focuses it, which also moves keyboard focus to the MacBook screen.
`Alt + Shift + Z` sends the current window to it.

## Testing the Zoom setup (macOS)

Tested on 2026-12-16 and 2026-12-17 with solo and audience-side checks.
The key use case works: sharing the Dell desktop, including switching workspaces while sharing. Starting a share of a single window and steps 1 to 4 and 6 to 10 also work.
After the undocked test, the re-dock was checked from the command line: workspaces 1 and 2 returned to the Dell, `Z` to the MacBook screen, and the bar title to the centre.

Known limitation: a single-window share does not include SketchyBar. If that window's workspace is no longer visible, the audience sees only a thin vertical line until you return to it. Share the whole Dell desktop when the audience needs to follow workspace changes; use a window share only when staying on that window's workspace.
Start a meeting on your own (Zoom lets you start one with nobody else in it), docked with the lid open, and check each of these.

1. Zoom opens on the MacBook screen and the Dell stays free.
2. Starting a screen share offers the Dell screen, and the share picker window is usable.
3. While sharing the Dell, the Zoom controls and the "you are sharing" bar are on the MacBook screen and do not cover the shared screen.
4. Switching workspaces on the Dell with `Alt + 1..0` keeps sharing, and the share follows what the Dell shows.
5. Sharing a single window instead of the screen works while its workspace remains visible. Switching away leaves the audience seeing only a thin vertical line; share the whole Dell desktop if you need to switch workspaces.
6. The chat and participants windows do not get stuck off screen or on the wrong monitor.
7. Zoom's own keyboard shortcuts still work next to the `Alt` bindings, and `Alt + Z` and `Alt + Shift + Z` behave.
8. Ending the meeting closes the windows cleanly, with no stray empty `Z` workspace on the bar.
9. Undocked (Dell unplugged), Zoom opens on the single screen and sharing still works.
10. `Alt + Shift + E` (the kill switch) restores normal window behaviour mid-call.

If sharing misbehaves, the safest fallback is to remove the `move-node-to-workspace Z` part of the Zoom rule and keep `layout floating`, so Zoom floats on whichever screen you are on.

## macOS key bindings

Workspace, focus and move bindings are listed under Navigation.
`Alt + Shift + E` toggles AeroSpace off and on, which is the kill switch if a window misbehaves.

| Keys | Action |
|---|---|
| `Alt + T` | New kitty. |
| `Alt + C` | Close the window. |
| `Alt + V` | Toggle floating. |
| `Alt + J` | Toggle split orientation. |
| `Alt + - / Alt + =` | Shrink or grow the window. |
| `Alt + L` | Sleep the display (locks if a password is required on wake). |
| `Alt + Shift + R` | Reload the AeroSpace config. |

## Navigation

### Common

- kitty tabs: `Ctrl+Shift+Left` and `Ctrl+Shift+Right`.
- tmux windows: `Alt+Left` and `Alt+Right`.
- tmux sessions: `Alt+Up` and `Alt+Down`.
- tmux project picker: `prefix + f`.

### Linux (Hyprland)

- Workspaces: `SUPER + 1..0`.
- Move a window to a workspace: `SUPER + SHIFT + 1..0`.
- Focus a window: `SUPER + arrows`.
- Scratchpad: `SUPER + S`, and `SUPER + SHIFT + S` to send the window to it.
- Next and previous workspace: `SUPER + mouse wheel`.
- Project picker: `SUPER + SHIFT + P`.

### macOS (AeroSpace)

Alt replaces SUPER.
Alt+Arrow keys belong to tmux, so directional focus uses Ctrl+Alt.

- Workspaces: `Alt + 1..0`.
- Move a window to a workspace: `Alt + Shift + 1..0`.
- Previous workspace: `Alt + Tab`.
- Focus a window: `Ctrl + Alt + arrows`.
- Move a window within the workspace: `Ctrl + Alt + Shift + arrows`.
- Scratch workspace: `Alt + S`, and `Alt + Shift + S` to send the window to it.
- Zoom workspace on the MacBook screen: `Alt + Z`, and `Alt + Shift + Z` to send the window to it.
- Project picker: `Alt + Shift + P`.

## Neovim notes

- Press `<leader>` (space) and wait to see which-key's list of available keys.
- `<leader>tc` toggles an aligned table view for CSV files.
- `<leader>G` is GitHub through octo.nvim, using the `gh` login.
For GitHub Enterprise, run `gh auth login --hostname <host>` and set `GH_HOST` for that repo in `~/.zshrc.local`.
- `<leader>hB` compares hunks against the branch point from the default branch.
`<leader>hq` lists all hunks in the quickfix list, and `<leader>hR` resets the comparison.
- obsidian.nvim loads the first time a markdown file inside a vault (a directory with `.obsidian`) is opened.
