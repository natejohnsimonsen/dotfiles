# env vars
export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/go/bin/:/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH
export XDG_CONFIG_HOME="$HOME/.config"

plugins=(
  git
  direnv
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# pretty
ZSH_THEME="gozilla"
autoload -U colors; colors

# load scripts
source $ZSH/oh-my-zsh.sh
eval "$(zoxide init zsh)"

# aliases
alias ls="eza --icons=always"
alias cd="z"
alias cat="bat --no-pager --style='plain'"

# fzf config
source ~/.config/zshrc/.fzf.sh

# put kubectx in right side of screen
source /opt/homebrew/etc/zsh-kubectl-prompt/kubectl.zsh
RPROMPT='%{$fg[magenta]%}($ZSH_KUBECTL_PROMPT)%{$reset_color%}'

function load_nvm() {
  export NVM_DIR="$HOME/.config/nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
}
