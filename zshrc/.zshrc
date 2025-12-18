# env vars
export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/go/bin/:/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH
export XDG_CONFIG_HOME="$HOME/.config"

# pretty
ZSH_THEME="gozilla"
autoload -U colors; colors
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# tmux auto start
if ! tmux ls &> /dev/null; then
  $XDG_CONFIG_HOME/tmux/session-starter.sh
fi

# use us-west-2 by default
export AWS_REGION=us-west-2

# aliases
alias ls="eza --icons=always"
alias cd="z"
alias cat="bat --no-pager --style='plain'"

# options
setopt inc_append_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt share_history

# fzf config
source ~/.config/zshrc/.fzf.sh

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
