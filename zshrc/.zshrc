# env vars
export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/go/bin/:/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH
export XDG_CONFIG_HOME="$HOME/.config"

# pretty
ZSH_THEME="gozilla"
autoload -U colors; colors
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# auto start
if ! tmux ls &> /dev/null; then
  $XDG_CONFIG_HOME/tmux/session-starter.sh
fi

function set-profile() {
  export AWS_PROFILE=$(aws configure list-profiles | grep "okta-admin-user" | fzf)
}

# aliases
alias ls="eza --icons=always"
alias cd="z"
alias cat="bat --no-pager --style='plain'"

# fzf config
source ~/.config/zshrc/.fzf.sh

function load_nvm() {
  export NVM_DIR="$HOME/.config/nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
}

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
