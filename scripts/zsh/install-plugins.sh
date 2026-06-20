#!/usr/bin/env sh
# Installs/updates the zsh plugins sourced from ~/.zshrc.
# ZSH_CUSTOM is set in ~/.profile to ~/.zsh.

PLUGIN_DIR="${ZSH_CUSTOM:-$HOME/.zsh}/plugins"
mkdir -p "$PLUGIN_DIR"

clone_or_pull() {
  url="$1"; dest="$2"
  if [ -d "$dest/.git" ]; then
    git -C "$dest" pull --ff-only --quiet
  else
    git clone --depth 1 "$url" "$dest"
  fi
}

clone_or_pull https://github.com/zsh-users/zsh-autosuggestions             "$PLUGIN_DIR/zsh-autosuggestions"
clone_or_pull https://github.com/zdharma-continuum/fast-syntax-highlighting "$PLUGIN_DIR/fast-syntax-highlighting"
clone_or_pull https://github.com/marlonrichert/zsh-autocomplete             "$PLUGIN_DIR/zsh-autocomplete"
