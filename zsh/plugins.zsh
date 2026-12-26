# Disable underline text for paths in zsh-syntax-highlighting
(( ${+ZSH_HIGHLIGHT_STYLES} )) || typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

ZSH_PLUGINS_DIR="$HOME/.zsh/plugins"

[ -f "$ZSH_PLUGINS_DIR/z/z.plugin.zsh" ] && source "$ZSH_PLUGINS_DIR/z/z.plugin.zsh"
[ -f "$ZSH_PLUGINS_DIR/z/zsh-z.plugin.zsh" ] && source "$ZSH_PLUGINS_DIR/z/zsh-z.plugin.zsh"

if [ -f "$ZSH_PLUGINS_DIR/fzf-zsh-plugin/fzf-zsh-plugin.plugin.zsh" ]; then
  source "$ZSH_PLUGINS_DIR/fzf-zsh-plugin/fzf-zsh-plugin.plugin.zsh"
elif command -v fzf >/dev/null 2>&1; then
  eval "$(fzf --zsh)" 2>/dev/null || true
fi

[ -f "$ZSH_PLUGINS_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && source "$ZSH_PLUGINS_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Keep zsh-syntax-highlighting last
[ -f "$ZSH_PLUGINS_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && source "$ZSH_PLUGINS_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
