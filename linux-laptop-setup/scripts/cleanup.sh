#!/bin/bash
#
# System Cleanup Script
# Removes unnecessary files and frees up disk space
#

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() { echo -e "${YELLOW}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }

echo "=================================="
echo "       System Cleanup"
echo "=================================="
echo ""

# Show disk usage before
BEFORE=$(df / | tail -1 | awk '{print $4}')
log_info "Disk space available before: $(df -h / | tail -1 | awk '{print $4}')"
echo ""

# Clean package cache
if command -v apt &> /dev/null; then
    log_info "Cleaning apt cache..."
    sudo apt autoremove -y
    sudo apt autoclean -y
    sudo apt clean
elif command -v dnf &> /dev/null; then
    log_info "Cleaning dnf cache..."
    sudo dnf autoremove -y
    sudo dnf clean all
elif command -v pacman &> /dev/null; then
    log_info "Cleaning pacman cache..."
    sudo pacman -Sc --noconfirm
fi

# Clean journal logs (keep last 7 days)
if command -v journalctl &> /dev/null; then
    log_info "Cleaning old journal logs..."
    sudo journalctl --vacuum-time=7d
fi

# Clean thumbnail cache
if [[ -d "$HOME/.cache/thumbnails" ]]; then
    log_info "Cleaning thumbnail cache..."
    rm -rf "$HOME/.cache/thumbnails"/*
fi

# Clean trash
if [[ -d "$HOME/.local/share/Trash" ]]; then
    log_info "Emptying trash..."
    rm -rf "$HOME/.local/share/Trash"/*
fi

# Docker cleanup (if installed)
if command -v docker &> /dev/null; then
    log_info "Cleaning Docker..."
    docker system prune -f
fi

# Flatpak cleanup
if command -v flatpak &> /dev/null; then
    log_info "Cleaning unused Flatpak runtimes..."
    flatpak uninstall --unused -y 2>/dev/null || true
fi

echo ""
AFTER=$(df / | tail -1 | awk '{print $4}')
FREED=$((AFTER - BEFORE))
log_success "Disk space available after: $(df -h / | tail -1 | awk '{print $4}')"
log_success "Freed approximately: $((FREED / 1024)) MB"
