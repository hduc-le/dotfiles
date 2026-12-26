# dotfiles

Minimal Zsh setup (no Oh My Zsh) for macOS and Ubuntu/Linux.

## Structure

- `zsh/.zshrc`: shared Zsh config (prompt, right-side clock, history, completion, OS-specific defaults)
- `zsh/aliases.zsh`: shared aliases (`ls`, `ll`, navigation, git, docker, tmux, process, disk usage)
- `zsh/plugins.zsh`: loads plugins from `~/.zsh/plugins/` (`z`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting`)
- `keybindings.sh`: terminal keybindings
- `install.sh`: clones/updates plugins and symlinks `~/.zshrc`

## Setup on a new machine

```bash
git clone https://github.com/hduc-le/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

Put machine-specific settings, tool paths, and secrets in `~/.zshrc.local` (not tracked in git).
