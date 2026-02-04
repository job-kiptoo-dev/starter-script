#!/usr/bin/env bash
set -e

echo "🚀 Bootstrapping Arch dev environment..."

# ----------------------
# System update
# ----------------------
sudo pacman -Syu --noconfirm

# ----------------------
# Core dev packages
# ----------------------
sudo pacman -S --noconfirm \
  git \
  curl \
  wget \
  unzip \
  base-devel \
  zsh \
  pnpm \
  docker \
  docker-compose \
  neovim \
  tmux

# ----------------------
# Enable Docker
# ----------------------
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER


#install node 
if ! command -v n &>/dev/null; then
  echo "Installing n (Node version manager)..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
  # in lieu of restarting the shell 
  \. "$HOME/.nvm/nvm.sh"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# ----------------------
# Install uv (Python)
# ----------------------
if ! command -v uv &>/dev/null; then
  echo "🐍 Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

# ----------------------
# Oh My Zsh
# ----------------------
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "✨ Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# ----------------------
# Zsh plugins
# ----------------------
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

git clone https://github.com/zsh-users/zsh-autosuggestions \
  $ZSH_CUSTOM/plugins/zsh-autosuggestions || true

git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  $ZSH_CUSTOM/plugins/zsh-syntax-highlighting || true

git clone https://github.com/zdharma-continuum/fast-syntax-highlighting \
  $ZSH_CUSTOM/plugins/fast-syntax-highlighting || true

echo "✅ Setup complete!"
echo "⚠️ Log out and back in for Docker + Zsh changes."

