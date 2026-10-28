#!/usr/bin/env bash
# Install the CLI tools that zsh/.zshrc, git/.gitconfig and tmux.conf integrate with.
# Idempotent: safe to re-run.
set -euo pipefail

sudo apt-get update -qq
sudo apt-get install -y \
  fzf fd-find bat ripgrep zoxide git-delta direnv lazygit btop jq xclip

# Debian/Ubuntu ship fd and bat under different names
mkdir -p "$HOME/.local/bin"
ln -sf /usr/bin/fdfind "$HOME/.local/bin/fd"
ln -sf /usr/bin/batcat "$HOME/.local/bin/bat"
