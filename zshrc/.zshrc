export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/go/bin/:/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH:/usr/local/bin/nvim-macos-arm64/bin
export XDG_CONFIG_HOME="$HOME/.config"

plugins=(
  git
  direnv
)

ZSH_THEME="gozilla"

# load scripts
source $ZSH/oh-my-zsh.sh
source $(brew --prefix nvm)/nvm.sh
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
eval "$(zoxide init zsh)"

# aliases
alias ls="eza --icons=always"
alias cd="z"
alias cat="bat --no-pager --style='plain'"

# fzf config
source ~/.config/zshrc/.fzf.sh

autoload -U colors; colors

# put kubectx in right side of screen
source /opt/homebrew/etc/zsh-kubectl-prompt/kubectl.zsh
RPROMPT='%{$fg[magenta]%}($ZSH_KUBECTL_PROMPT)%{$reset_color%}'
