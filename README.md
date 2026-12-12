# dotfiles

My configuration files for an Arch Linux desktop running Hyprland.
Each top-level directory is a [GNU Stow](https://www.gnu.org/software/stow/) package that mirrors the layout of `$HOME`.

## Packages

| Package | Installs to | Notes |
|---|---|---|
| `git` | `~/.gitconfig`, `~/.config/git/ignore` | Identity and global ignore. |
| `hypr` | `~/.config/hypr` | Hyprland (Lua config), hypridle, hyprlock, hyprpaper and wallpapers. |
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
stow -t ~ git hypr kitty nvim rofi systemd tmux waybar zshrc
```

Stow refuses to overwrite existing files, so move any existing config out of the way first.

## Dependencies

- Hyprland 0.55 or newer, because the config is native Lua.
- Neovim with `vim.pack` support (0.12 or newer).
- `hyprpaper`, `hypridle`, `hyprlock`, `waybar`, `rofi`, `swaync` and `kitty`.
- [tpm](https://github.com/tmux-plugins/tpm) cloned to `~/.tmux/plugins/tpm`, then press `prefix + I` in tmux to install the plugins.
- [oh-my-zsh](https://ohmyz.sh/) with the `zsh-completions`, `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins.
- FiraCode Nerd Font.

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
