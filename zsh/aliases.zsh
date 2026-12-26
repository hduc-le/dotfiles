# ls
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Misc
alias gpus='nvidia-smi'
alias zshreload='source ~/.zshrc'
alias bashreload='source ~/.bashrc'
alias rs='rsync -av --progress'
alias cc='claude --dangerously-skip-permissions'
alias cdx='codex --yolo'
alias gg='agy --dangerously-skip-permissions'

# Git
alias g='git'
alias ga='git add'
alias gadd='git add'
alias gau='git add -u'
alias gbr='git branch'
alias gc='git commit'
alias gcmm='git commit -m'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gd='git diff'
alias gdiff='git diff'
alias gl='git pull'
alias gpull='git pull'
alias gp='git push'
alias gpush='git review'
alias grv='git review'
alias gst='git status'

# Docker
alias dco='docker compose'

# Process
alias psa='ps aux'
alias psg='ps aux | grep -i'
alias kill9='kill -9'

# Disk usage
alias df='df -h'
alias du='du -h'
alias dus='du -sh'
alias ducks='du -cks * | sort -rn | head'

# tmux
alias t='tmux'
alias ta='tmux attach -t'
alias tls='tmux ls'
alias tn='tmux new -s'
alias tk='tmux kill-session -t'
