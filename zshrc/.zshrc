export ZSH="$HOME/.oh-my-zsh"
export PATH=/usr/local/go/bin:/opt/homebrew/bin:/Users/nate/.local/bin:$PATH
export PATH=$PATH
export CLICOLOR=1
export XDG_CONFIG_HOME="$HOME/.config"

plugins=(
  git
  direnv
)

ZSH_THEME="gozilla"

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
    echo 0 | gimme-aws-creds --mfa-code "$auth_code"
}

bundlenotes() {
  notes_dir="$HOME/Code/notes/work"
  output_zip="$HOME/Downloads/work-notes.zip"

  # Add files modified in the last 7 days
  find "$notes_dir" -type f -mtime -7 -print0 | while IFS= read -r -d $'\0' file; do
    zip -j "$output_zip" "$file"
  done

  # Add the prompt.txt file if it exists in the notes directory
  if [[ -f "$notes_dir/prompt.txt" ]]; then
    zip -j "$output_zip" "$notes_dir/prompt.txt"
  fi

  # Go to downloads, unzip, and clean up
  cd "$HOME/Downloads"
  unzip "./work-notes.zip"
  rm "work-notes.zip"
  cd -
}

worknote() {
  local worknote_path="$HOME/Code/notes/work"
  local curr_date=$(date +"%Y-%m-%d")
  local target_file="$worknote_path/$curr_date.md"
  
  # Check if directory exists
  if [ ! -d "$worknote_path" ]; then
    echo "Error: Work notes directory does not exist: $worknote_path"
    return 1
  fi
  
  # Check if template exists
  if [ ! -f "$worknote_path/template.md" ]; then
    echo "Error: Template file does not exist: $worknote_path/template.md"
    return 1
  fi
  
  # Check if the file already exists
  if [ ! -f "$target_file" ]; then
    # File doesn't exist, copy the template
    cp "$worknote_path/template.md" "$target_file"
    echo "Created new work note from template for $curr_date"
  else
    echo "Work note for $curr_date already exists, opening existing file"
  fi
  
  # Check if lvim exists
  if ! command -v lvim &> /dev/null; then
    echo "Error: lvim is not installed or not in PATH"
    return 1
  fi
  
  # Open the file with lvim regardless
  lvim "$target_file"
}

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
alias v="lvim"
alias tf="terraform"
alias tp="telepresence"
alias k="kubectl"
alias sd="osascript -e 'tell app \"System Events\" to shut down'"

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

# get the kubernetes context
autoload -U colors; colors
source /opt/homebrew/etc/zsh-kubectl-prompt/kubectl.zsh
RPROMPT='%{$fg[magenta]%}($ZSH_KUBECTL_PROMPT)%{$reset_color%}'
