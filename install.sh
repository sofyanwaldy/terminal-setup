#!/usr/bin/env bash
# Bootstrap script — run once on a new macOS machine.
# Usage: bash install.sh
set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Dotfiles: $DOTFILES"

# ── 1. Homebrew ──────────────────────────────────────────────────────────────
if ! command -v brew >/dev/null 2>&1; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  # Apple Silicon path
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# ── 2. Brew packages ─────────────────────────────────────────────────────────
echo "==> Installing brew packages..."
brew install \
  neovim \
  git \
  git-delta \
  lazygit \
  gh \
  fzf \
  fd \
  bat \
  eza \
  zoxide \
  direnv \
  atuin \
  starship \
  ripgrep \
  zsh-autosuggestions \
  zsh-syntax-highlighting \
  openjdk@17 \
  ruby \
  go \
  node \
  podman \
  podman-compose

# ── 3. nvm ───────────────────────────────────────────────────────────────────
if [[ ! -d "$HOME/.nvm" ]]; then
  echo "==> Installing nvm..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
fi

# ── 4. uv (Python env manager) ───────────────────────────────────────────────
if ! command -v uv >/dev/null 2>&1; then
  echo "==> Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

# ── 5. Symlink configs ───────────────────────────────────────────────────────
echo "==> Symlinking configs..."

# zsh
mkdir -p ~/.config/zsh
ln -sf "$DOTFILES/zsh/.zshrc"       ~/.zshrc
ln -sf "$DOTFILES/zsh/functions.zsh" ~/.config/zsh/functions.zsh

# nvim
mkdir -p ~/.config
ln -sf "$DOTFILES/nvim" ~/.config/nvim

# git
ln -sf "$DOTFILES/git/.gitconfig"       ~/.gitconfig
ln -sf "$DOTFILES/git/.gitignore_global" ~/.gitignore_global

# starship
mkdir -p ~/.config
ln -sf "$DOTFILES/starship/starship.toml" ~/.config/starship.toml

# ── 6. Secrets template ──────────────────────────────────────────────────────
if [[ ! -f ~/.config/zsh/secrets.env ]]; then
  echo "==> Creating secrets.env from template..."
  cp "$DOTFILES/zsh/secrets.env.example" ~/.config/zsh/secrets.env
  chmod 600 ~/.config/zsh/secrets.env
  echo "    Edit ~/.config/zsh/secrets.env and fill in your tokens."
fi

# ── 7. Mason LSP / formatters (run inside nvim) ───────────────────────────────
echo ""
echo "==> Done! Open nvim and run:  :MasonInstall lua-language-server typescript-language-server pyright gopls vue-language-server eslint-lsp prettierd ruff stylua shfmt"
echo "    Treesitter parsers install automatically on first open."
echo ""
echo "    Don't forget to fill in ~/.config/zsh/secrets.env"
echo "    and update ~/.gitconfig with your name/email."
