echo 'export ZDOTDIR="$HOME/.config/zshrc"' >~/.zprofile
mkdir ~/Code
cd ~/Code
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
brew install k9s
brew install --cask alacritty
brew install --cask brave-browser
brew install git
brew install --cask betterdisplay
brew install go
brew install neovim
brew install make
brew install --cask slack
brew install python@3.13
brew install nvm
brew install ripgrep
brew install tmux
brew install stow
brew install --cask nikitabobko/tap/aerospace
brew install zoxide
brew install eza
brew install fzf
brew install bat
brew install terraform
brew install kubectl
brew install docker
brew install spotify
stow .
git clone https://github.com/natejsimonsen/dotfiles.git
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
