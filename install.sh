#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
PLUGINS_DIR="$HOME/.zsh/plugins"

mkdir -p "$PLUGINS_DIR"

clone_or_update() {
  local name="$1"
  local url="$2"
  local dest="$PLUGINS_DIR/$name"

  if [ -d "$dest/.git" ]; then
    echo "Updating $name..."
    git -C "$dest" pull --ff-only
  elif [ -d "$dest" ]; then
    echo "Skipping $name (already exists at $dest)"
  else
    echo "Cloning $name..."
    git clone --depth 1 "$url" "$dest"
  fi
}

clone_or_update "z" "https://github.com/agkozak/zsh-z.git"
clone_or_update "zsh-autosuggestions" "https://github.com/zsh-users/zsh-autosuggestions.git"
clone_or_update "zsh-syntax-highlighting" "https://github.com/zsh-users/zsh-syntax-highlighting.git"

# Backup existing ~/.zshrc if it is a regular file (not already our symlink)
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
  backup="$HOME/.zshrc.backup.$(date +%Y%m%d%H%M%S)"
  cp "$HOME/.zshrc" "$backup"
  echo "Backed up existing ~/.zshrc to $backup"
fi

ln -sf "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
echo "Linked ~/.zshrc -> $DOTFILES_DIR/zsh/.zshrc"

if ! command -v zsh >/dev/null 2>&1; then
  echo "Note: zsh is not installed yet (Ubuntu: sudo apt install zsh; macOS: built-in)."
fi

echo "Done. Put machine-specific config in ~/.zshrc.local and restart your shell."
