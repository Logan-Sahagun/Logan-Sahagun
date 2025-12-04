#!/bin/bash
# Custom aliases - source this file or add to .bashrc
# Logan Sahagun's Linux Setup

# ========================================
# Navigation
# ========================================
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

# ========================================
# Listing
# ========================================
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias lt='ls -lt'                # Sort by time
alias lh='ls -lh'                # Human readable sizes

# ========================================
# Git
# ========================================
alias g='git'
alias gs='git status'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias gf='git fetch'
alias gb='git branch'
alias gco='git checkout'
alias gd='git diff'
alias gl='git log --oneline -20'
alias glog='git log --graph --oneline --decorate'

# ========================================
# Docker
# ========================================
alias d='docker'
alias dc='docker compose'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcl='docker compose logs -f'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a'
alias dimg='docker images'
alias dexec='docker exec -it'
alias dlogs='docker logs -f'
alias dprune='docker system prune -af'
alias dstop='docker stop $(docker ps -q)'

# ========================================
# System
# ========================================
alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias remove='sudo apt remove'
alias search='apt search'
alias ports='ss -tulanp'
alias myip='curl -s ifconfig.me && echo'
alias localip='hostname -I | awk "{print \$1}"'
alias mem='free -h'
alias disk='df -h'
alias cpu='htop'
alias temp='sensors 2>/dev/null || echo "Install lm-sensors"'

# ========================================
# Safety nets
# ========================================
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias mkdir='mkdir -pv'

# ========================================
# Quick edits
# ========================================
alias bashrc='${EDITOR:-vim} ~/.bashrc'
alias vimrc='${EDITOR:-vim} ~/.vimrc'
alias hosts='sudo ${EDITOR:-vim} /etc/hosts'

# ========================================
# Misc
# ========================================
alias c='clear'
alias h='history'
alias reload='source ~/.bashrc'
alias week='date +%V'
alias path='echo -e ${PATH//:/\\n}'
alias now='date +"%Y-%m-%d %H:%M:%S"'
alias weather='curl -s wttr.in?format=3'
