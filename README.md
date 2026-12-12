# dotfiles

My configuration files for an Arch Linux desktop running Hyprland.
Each top-level directory is a [GNU Stow](https://www.gnu.org/software/stow/) package that mirrors the layout of `$HOME`.

## Packages

| Package | Installs to | Notes |
|---|---|---|
| `bin` | `~/.local/bin` | `tmux-sessionizer`, the project picker for tmux. |
| `git` | `~/.gitconfig`, `~/.config/git/ignore` | Identity and global ignore. |
| `hypr` | `~/.config/hypr`, `~/.local/bin` | Hyprland (Lua config), hypridle, hyprlock, hyprpaper, wallpapers and `hypr-project` (project per workspace). |
| `kitty` | `~/.config/kitty` | Terminal, FiraCode Nerd Font. |
| `nvim` | `~/.config/nvim` | Neovim using the built-in `vim.pack` plugin manager. |
| `rofi` | `~/.config/rofi` | Launcher, gruvbox-dark-hard system theme. |
| `systemd` | `~/.config/systemd/user` | User units that run tmux at boot and save its sessions. |
| `tmux` | `~/.tmux.conf` | Gruvbox theme, resurrect and continuum. |
| `waybar` | `~/.config/waybar` | Status bar, gruvbox theme. |
| `zshrc` | `~/.zshrc` | oh-my-zsh with autosuggestions and syntax highlighting. |

## Install

Clone the repo into `~/dotfiles` and stow the packages you want.

```sh
git clone https://github.com/pharabus/dotfiles ~/dotfiles
cd ~/dotfiles
stow -t ~ bin git hypr kitty nvim rofi systemd tmux waybar zshrc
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

## Navigation

- kitty tabs: `Ctrl+Shift+Left` and `Ctrl+Shift+Right`.
- tmux windows: `Alt+Left` and `Alt+Right`.
- tmux sessions: `Alt+Up` and `Alt+Down`.
- Hyprland workspaces: `SUPER + 1..0`.

## Neovim notes

- Press `<leader>` (space) and wait to see which-key's list of available keys.
- `<leader>tc` toggles an aligned table view for CSV files.
- `<leader>G` is GitHub through octo.nvim, using the `gh` login.
For GitHub Enterprise, run `gh auth login --hostname <host>` and set `GH_HOST` for that repo in `~/.zshrc.local`.
- `<leader>hB` compares hunks against the branch point from the default branch.
`<leader>hq` lists all hunks in the quickfix list, and `<leader>hR` resets the comparison.
- obsidian.nvim loads the first time a markdown file inside a vault (a directory with `.obsidian`) is opened.
