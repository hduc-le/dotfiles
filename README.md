# dotfiles

Minimal Zsh setup (no Oh My Zsh) for macOS and Ubuntu/Linux.

## Structure

- `zsh/.zshrc`: shared Zsh config (prompt, right-side clock, history, completion, OS-specific defaults)
- `zsh/aliases.zsh`: shared aliases (`ls`, `ll`, navigation, git, docker, tmux, process, disk usage)
- `zsh/plugins.zsh`: loads plugins from `~/.zsh/plugins/` (`z`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting`)
- `tmux/.tmux.conf`: tmux config (backtick prefix, vi copy mode, OSC52 clipboard, Tokyo Night colors)
- `git/.gitconfig`: shared Git defaults and aliases (includes `~/.gitconfig.local`)
- `bin/pidtree`: cross-platform process ancestry, descendant tree, and target details (`pidtree <pid> [-u] [-f] [-q] [-p]`)
- `keybindings.sh`: terminal keybindings
- `install.sh`: clones/updates plugins, symlinks `~/.zshrc`, `~/.tmux.conf`, `~/.gitconfig`, and checks `zsh`/`tmux`/`fzf`

## Setup on a new machine

```bash
git clone https://github.com/hduc-le/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

Put machine-specific settings, tool paths, and secrets in `~/.zshrc.local` (not tracked in git).
