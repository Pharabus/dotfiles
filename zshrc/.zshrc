# oh-my-zsh
export ZSH=$HOME/.oh-my-zsh
ZSH_THEME="agnoster"
plugins=(git zsh-completions web-search zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

# Keep PATH entries unique so re-sourcing this file doesn't duplicate them.
typeset -U path
export DOTNET_ROOT=/usr/share/dotnet

export EDITOR=nvim
alias vim="nvim"

# Autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#83a598,standout"
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE="20"
ZSH_AUTOSUGGEST_USE_ASYNC=1

# Truncate agnoster's path segment: once 4+ dirs deep, show …/ + last 3 dirs.
# Keeps deep paths from eating most of the prompt width.
prompt_dir() {
  prompt_segment blue $CURRENT_FG '%(4~|…/%3~|%~)'
}

# History behaviour
setopt HIST_IGNORE_ALL_DUPS  # drop older duplicate commands from history
setopt SHARE_HISTORY         # share history live across open shells

# Machine-specific overrides (not tracked in git)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
