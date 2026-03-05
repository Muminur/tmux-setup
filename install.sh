#!/usr/bin/env bash
set -e

# tmux setup: installs tmux, TPM, config, and plugins in one shot
# Usage: curl -sL <raw-url>/install.sh | bash

echo "Installing tmux..."
if command -v brew &>/dev/null; then
  brew install tmux 2>/dev/null || echo "tmux already installed"
elif command -v apt-get &>/dev/null; then
  sudo apt-get update -qq && sudo apt-get install -y tmux
elif command -v dnf &>/dev/null; then
  sudo dnf install -y tmux
elif command -v pacman &>/dev/null; then
  sudo pacman -S --noconfirm tmux
else
  echo "No supported package manager found. Install tmux manually."
  exit 1
fi

echo "Installing TPM..."
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm 2>/dev/null || true

echo "Installing config..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$SCRIPT_DIR/.tmux.conf" ]; then
  cp "$SCRIPT_DIR/.tmux.conf" ~/.tmux.conf
else
  curl -sL "https://raw.githubusercontent.com/Muminur/tmux-setup/main/.tmux.conf" -o ~/.tmux.conf
fi

echo "Installing plugins..."
~/.tmux/plugins/tpm/bin/install_plugins

echo "Done! Start tmux with: tmux new -s dev"
