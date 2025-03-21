export ZSH="$HOME/.oh-my-zsh"
export PATH=/Users/nate/.local/bin:$PATH
export PATH=/opt/homebrew/opt/mysql-client/bin:$PATH
export PATH=/opt/homebrew/bin:$PATH
export PATH=$PATH:/usr/local/go/bin
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
export CLICOLOR=1
export XDG_CONFIG_HOME="$HOME/.config"

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  direnv
)

ZSH_THEME="gozilla"

source $ZSH/oh-my-zsh.sh
source $(brew --prefix nvm)/nvm.sh
source /Users/nate/.config/op/plugins.sh

alias ls="eza --icons=always"
alias cd="z"
alias cat="bat --no-pager --style='plain'"
alias v="lvim"

eval "$(zoxide init zsh)"

# Function to retrieve Okta auth code using 1Password CLI
auth() {
    local item_name="Okta"

    # Use the 1Password CLI to fetch the auth code
    auth_code=$(op item get "$item_name" --otp 2>/dev/null)

    if [[ -z "$auth_code" ]]; then
        echo "Error: Could not retrieve auth code from 1Password." >&2
        return 1
    fi

    echo "Auth code retrieved successfully."

    # Pass the auth code directly to gimme-aws-creds
    gimme-aws-creds --mfa-code "$auth_code"
}

alias sx="tmux send-keys -t $(tmux display -p '#S') 'sessionx' Enter"
bindkey '^O' sx

# ---- FZF -----

# Set up fzf key bindings and fuzzy completion
eval "$(fzf --zsh)"

# fzf dracula theme
fg="#CBE0F0"          
bg=""
bg_highlight="#44475A"
purple="#BD93F9"
blue="#8BE9FD"
cyan="#2CF9ED"

export FZF_DEFAULT_OPTS="--color=fg:${fg},bg:${bg},hl:${purple},fg+:${fg},bg+:${bg_highlight},hl+:${purple},info:${blue},prompt:${cyan},pointer:${cyan},marker:${cyan},spinner:${cyan},header:${cyan}"

# -- Use fd instead of fzf --

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal
# - See the source code (completion.{bash,zsh}) for the details.
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"

export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo \${}'"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "$show_file_or_dir_preview" "$@" ;;
  esac
}

eval $(thefuck --alias)

bindkey -v

# get the kubernetes context
autoload -U colors; colors
source /opt/homebrew/etc/zsh-kubectl-prompt/kubectl.zsh
RPROMPT='%{$fg[blue]%}($ZSH_KUBECTL_PROMPT)%{$reset_color%}'
