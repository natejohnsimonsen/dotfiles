# env vars
export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/go/bin/:/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH
export XDG_CONFIG_HOME="$HOME/.config"

# pretty
ZSH_THEME="gozilla"
autoload -U colors; colors
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

export AWS_REGION=us-west-2
export EDITOR="nvim"

alias ls="eza --icons=always"
alias cd="z"
alias cat="bat --no-pager --style='plain'"

setopt inc_append_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt share_history

source ~/.config/zshrc/.fzf.sh

function new-session() {
  tmux new -s $1 -c ~/Code/$1 -d
}

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
