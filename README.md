# Dotfiles

macOS development environment managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Prerequisites

- macOS
- Homebrew
- GNU Stow (`brew install stow`)

## Quick Start

```bash
# Clone the repo
git clone git@github.com:natejsimonsen/dotfiles.git ~/Code/dotfiles
cd ~/Code/dotfiles

# Install dependencies (optional - installs all brew packages)
./install.sh

# Stow all packages to ~/.config
stow .

# Stow packages that target home directory
stow -t ~ claude
ln -s ~/Code/dotfiles/starship.toml ~/.config/starship.toml
```

## Packages

| Package | Target | Description |
|---------|--------|-------------|
| `aerospace` | `~/.config` | [AeroSpace](https://github.com/nikitabobko/AeroSpace) tiling window manager |
| `alacritty` | `~/.config` | [Alacritty](https://alacritty.org/) terminal emulator |
| `claude` | `~` | [Claude Code](https://claude.ai/code) CLI configuration |
| `k9s` | `~/.config` | [K9s](https://k9scli.io/) Kubernetes TUI |
| `nvim` | `~/.config` | [Neovim](https://neovim.io/) with [AstroNvim](https://astronvim.com/) |
| `theme` | `~/.config` | Shared theme assets (wallpapers) |
| `tmux` | `~/.config` | [tmux](https://github.com/tmux/tmux) terminal multiplexer |
| `zshrc` | `~/.config` | Zsh configuration with Oh My Zsh |

**Standalone files:**
- `starship.toml` - [Starship](https://starship.rs/) prompt config (manually symlink to `~/.config/`)

## Stow Usage

Most packages target `~/.config` (set in `.stowrc`):

```bash
# Stow all packages to ~/.config
stow .

# Stow a specific package
stow nvim
```

**Special cases** - these target the home directory instead:

```bash
# Claude Code config (targets ~/.claude)
stow -t ~ claude
```

## Package Details

### Claude Code (`claude`)

Claude Code CLI settings, custom commands, and agents.

**Contents:**
- `settings.json` - Claude Code settings with notification hooks
- `CLAUDE.md` - Personal instructions for Claude
- `commands/` - Custom slash commands
- `agents/` - Custom agent definitions

**Gitignored** (not committed):
- `.mcp.json` - MCP server config (contains API tokens)
- `history.jsonl`, `cache/`, `debug/`, `projects/`, `todos/`, etc.

**Setup:**
```bash
stow -t ~ claude
```

### Zsh (`zshrc`)

Uses `ZDOTDIR` to load zsh config from `~/.config/zshrc` instead of `~`.

The `install.sh` script sets this up:
```bash
echo 'export ZDOTDIR="$HOME/.config/zshrc"' > ~/.zprofile
```

### Tmux (`tmux`)

Requires [TPM](https://github.com/tmux-plugins/tpm) for plugin management:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

After starting tmux, press `prefix + I` to install plugins.

## Installed Tools

The `install.sh` script installs these via Homebrew:

**CLI Tools:**
- git, ripgrep, fzf, bat, eza, zoxide
- nvm, go, python, make
- terraform, kubectl, docker

**Applications:**
- Neovim, Alacritty, tmux
- AeroSpace, BetterDisplay
- Brave Browser, Slack, Spotify
- K9s

## Adding New Packages

1. Create a directory with the package name
2. Mirror the target directory structure inside it
3. Run `stow <package-name>`

Example for a new tool that lives in `~/.config/mytool/`:
```bash
mkdir -p mytool/mytool
echo "config here" > mytool/mytool/config.yaml
stow mytool
# Creates ~/.config/mytool/config.yaml
```

For packages targeting `~` instead of `~/.config`:
```bash
mkdir -p mytool/.mytool
echo "config" > mytool/.mytool/config
stow -t ~ mytool
# Creates ~/.mytool/config
```
