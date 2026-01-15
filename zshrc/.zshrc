# env vars
export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/go/bin/:/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH
export XDG_CONFIG_HOME="$HOME/.config"

# pretty
ZSH_THEME="gozilla"
autoload -U colors; colors
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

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

# funcs
function new-session() {
  tmux new -s $1 -c ~/Code/$1 -d
}

export EDITOR="nvim"

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(direnv hook zsh)"

export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
