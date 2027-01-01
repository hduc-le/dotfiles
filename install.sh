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
clone_or_update "fzf-zsh-plugin" "https://github.com/unixorn/fzf-zsh-plugin.git"
clone_or_update "zsh-autosuggestions" "https://github.com/zsh-users/zsh-autosuggestions.git"
clone_or_update "zsh-syntax-highlighting" "https://github.com/zsh-users/zsh-syntax-highlighting.git"

link_file() {
  local src="$1"
  local dest="$2"

  if [ -f "$dest" ] && [ ! -L "$dest" ]; then
    backup="${dest}.backup.$(date +%Y%m%d%H%M%S)"
    cp "$dest" "$backup"
    echo "Backed up existing $dest to $backup"
  fi

  ln -sf "$src" "$dest"
  echo "Linked $dest -> $src"
}

link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"

for tool in zsh tmux fzf; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Note: $tool is not installed yet (Ubuntu: sudo apt install $tool; macOS: brew install $tool)."
  fi
done

echo "Done. Put machine-specific config in ~/.zshrc.local / ~/.gitconfig.local and restart your shell."
