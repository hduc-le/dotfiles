export EDITOR='vim'
export PATH="$HOME/dotfiles/bin:$PATH"

case "$OSTYPE" in
  darwin*)
    [ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
    export CLICOLOR=1
    ;;
  linux*)
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    ;;
esac

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_DUPS

# Tab completion (-u avoids warnings on shared/group-writable cluster directories)
autoload -Uz compinit && compinit -u

# Keybindings
[ -f "$HOME/dotfiles/keybindings.sh" ] && source "$HOME/dotfiles/keybindings.sh"
bindkey "\e\e[D" backward-word
bindkey "\e\e[C" forward-word

# Common aliases
[ -f "$HOME/dotfiles/zsh/aliases.zsh" ] && source "$HOME/dotfiles/zsh/aliases.zsh"

# Machine-specific config and secrets (not tracked in git)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# Prompt (override PROMPT_COLOR in ~/.zshrc.local, e.g. PROMPT_COLOR=cyan on local)
PROMPT_COLOR="${PROMPT_COLOR:-75}"
PROMPT="%B%F{${PROMPT_COLOR}}%n@%m%f%b:%F{cyan}%~%f$ "
RPROMPT='%F{245}[%D{%H:%M:%S %Z}]%f'

# Plugins (loaded last so zsh-syntax-highlighting wraps everything cleanly)
[ -f "$HOME/dotfiles/zsh/plugins.zsh" ] && source "$HOME/dotfiles/zsh/plugins.zsh"

# opencode
export PATH=/Users/ducle/.opencode/bin:$PATH
