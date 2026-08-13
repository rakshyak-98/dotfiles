#!/usr/bin/env bash
# Link only configs that already exist in $HOME into ~/.dotfiles packages.
# Does NOT create new home paths for package-only files.
set -euo pipefail

DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

link_existing() {
  local pkg="$1" rel="$2"
  local home_path="$HOME/$rel"
  local pkg_path="$DOTFILES/$pkg/$rel"

  [[ -e "$home_path" ]] || { echo "SKIP  (absent): $rel"; return 0; }

  if [[ -L "$home_path" ]]; then
    if [[ "$(readlink -f "$home_path")" == "$(readlink -f "$pkg_path")" ]]; then
      echo "OK    $rel"
    else
      echo "SKIP  (other link): $rel"
    fi
    return 0
  fi

  mkdir -p "$(dirname "$pkg_path")"
  if [[ -d "$home_path" ]]; then
    rm -rf "$pkg_path"
    cp -a "$home_path" "$pkg_path"
    rm -rf "$home_path"
    ln -s "$pkg_path" "$home_path"
    echo "LINK  (dir)  $rel"
  else
    cp -a "$home_path" "$pkg_path"
    rm -f "$home_path"
    ln -s "$pkg_path" "$home_path"
    echo "LINK  (file) $rel"
  fi
}

link_existing zsh .zshrc
link_existing zsh .zshenv
link_existing alacritty .config/alacritty/alacritty.toml
link_existing alacritty .config/alacritty/themes/dark.toml
link_existing alacritty .config/alacritty/themes/light.toml
link_existing alacritty .config/alacritty/themes/habamax.toml
link_existing tmux .config/tmux/tmux.conf
link_existing tmux .config/tmux/themes/dark.conf
link_existing tmux .config/tmux/themes/light.conf
link_existing tmux .config/tmux/themes/habamax.conf
link_existing zed .config/zed/settings.json
link_existing zed .config/zed/keymap.json
link_existing zed .config/zed/themes/habamax.json
link_existing git .gitconfig
link_existing git .config/git/.gitignore
link_existing nvim-config .config/nvim
link_existing gh .config/gh/config.yml
link_existing gh .config/gh/hosts.yml
link_existing i3 .config/i3/config
link_existing vim .vimrc
link_existing vim .vim/themes/habamax.vim
link_existing bash .bashrc
link_existing bash .profile
link_existing ranger .config/ranger
link_existing obsidian .config/obsidian/obsidian.json
