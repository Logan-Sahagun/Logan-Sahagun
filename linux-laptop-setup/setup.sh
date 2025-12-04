#!/bin/bash
#
# Linux Laptop Setup Script
# Author: Logan Sahagun
# Description: Automated setup for a fresh Linux installation
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Check if running as root
check_root() {
    if [[ $EUID -eq 0 ]]; then
        log_error "Don't run this script as root. It will ask for sudo when needed."
        exit 1
    fi
}

# Detect package manager
detect_package_manager() {
    if command -v apt &> /dev/null; then
        PKG_MANAGER="apt"
        PKG_INSTALL="sudo apt install -y"
        PKG_UPDATE="sudo apt update && sudo apt upgrade -y"
    elif command -v dnf &> /dev/null; then
        PKG_MANAGER="dnf"
        PKG_INSTALL="sudo dnf install -y"
        PKG_UPDATE="sudo dnf upgrade -y"
    elif command -v pacman &> /dev/null; then
        PKG_MANAGER="pacman"
        PKG_INSTALL="sudo pacman -S --noconfirm"
        PKG_UPDATE="sudo pacman -Syu --noconfirm"
    else
        log_error "Unsupported package manager"
        exit 1
    fi
    log_info "Detected package manager: $PKG_MANAGER"
}

# Update system
update_system() {
    log_info "Updating system packages..."
    eval "$PKG_UPDATE"
    log_success "System updated!"
}

# Install essential packages
install_essentials() {
    log_info "Installing essential packages..."

    ESSENTIALS=(
        git
        curl
        wget
        vim
        htop
        tmux
        tree
        unzip
        jq
        net-tools
    )

    for pkg in "${ESSENTIALS[@]}"; do
        log_info "Installing $pkg..."
        $PKG_INSTALL "$pkg" || log_warning "Failed to install $pkg"
    done

    log_success "Essential packages installed!"
}

# Install Docker
install_docker() {
    if command -v docker &> /dev/null; then
        log_warning "Docker is already installed"
        return
    fi

    log_info "Installing Docker..."

    if [[ "$PKG_MANAGER" == "apt" ]]; then
        # Add Docker's official GPG key
        sudo apt install -y ca-certificates curl gnupg
        sudo install -m 0755 -d /etc/apt/keyrings
        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
        sudo chmod a+r /etc/apt/keyrings/docker.gpg

        # Add the repository
        echo \
          "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
          $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
          sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

        sudo apt update
        sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    elif [[ "$PKG_MANAGER" == "dnf" ]]; then
        sudo dnf install -y dnf-plugins-core
        sudo dnf config-manager --add-repo https://download.docker.com/linux/fedora/docker-ce.repo
        sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    elif [[ "$PKG_MANAGER" == "pacman" ]]; then
        sudo pacman -S --noconfirm docker docker-compose
    fi

    # Add user to docker group
    sudo usermod -aG docker "$USER"
    sudo systemctl enable docker
    sudo systemctl start docker

    log_success "Docker installed! Log out and back in to use Docker without sudo."
}

# Install development tools
install_dev_tools() {
    log_info "Installing development tools..."

    DEV_TOOLS=(
        build-essential
        python3
        python3-pip
        nodejs
        npm
    )

    # Adjust package names for different distros
    if [[ "$PKG_MANAGER" == "pacman" ]]; then
        DEV_TOOLS=(base-devel python python-pip nodejs npm)
    elif [[ "$PKG_MANAGER" == "dnf" ]]; then
        DEV_TOOLS=(gcc gcc-c++ make python3 python3-pip nodejs npm)
    fi

    for pkg in "${DEV_TOOLS[@]}"; do
        log_info "Installing $pkg..."
        $PKG_INSTALL "$pkg" || log_warning "Failed to install $pkg"
    done

    log_success "Development tools installed!"
}

# Setup SSH key
setup_ssh() {
    if [[ -f "$HOME/.ssh/id_ed25519" ]]; then
        log_warning "SSH key already exists"
        return
    fi

    log_info "Generating SSH key..."
    mkdir -p "$HOME/.ssh"
    ssh-keygen -t ed25519 -f "$HOME/.ssh/id_ed25519" -N "" -C "$USER@$(hostname)"

    log_success "SSH key generated!"
    log_info "Your public key:"
    cat "$HOME/.ssh/id_ed25519.pub"
}

# Configure Git
configure_git() {
    log_info "Configuring Git..."

    read -rp "Enter your Git name: " git_name
    read -rp "Enter your Git email: " git_email

    git config --global user.name "$git_name"
    git config --global user.email "$git_email"
    git config --global init.defaultBranch main
    git config --global pull.rebase false

    log_success "Git configured!"
}

# Install flatpak apps
install_flatpak_apps() {
    if ! command -v flatpak &> /dev/null; then
        log_info "Installing Flatpak..."
        $PKG_INSTALL flatpak
        flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    fi

    log_info "Installing Flatpak apps..."

    FLATPAK_APPS=(
        com.spotify.Client
        com.discordapp.Discord
        md.obsidian.Obsidian
        com.visualstudiocode.code
    )

    for app in "${FLATPAK_APPS[@]}"; do
        log_info "Installing $app..."
        flatpak install -y flathub "$app" || log_warning "Failed to install $app"
    done

    log_success "Flatpak apps installed!"
}

# Copy dotfiles
setup_dotfiles() {
    log_info "Setting up dotfiles..."

    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    DOTFILES_DIR="$SCRIPT_DIR/dotfiles"

    if [[ -d "$DOTFILES_DIR" ]]; then
        # Backup and copy .bashrc
        if [[ -f "$DOTFILES_DIR/.bashrc" ]]; then
            cp "$HOME/.bashrc" "$HOME/.bashrc.backup" 2>/dev/null || true
            cp "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
        fi

        # Copy .vimrc
        if [[ -f "$DOTFILES_DIR/.vimrc" ]]; then
            cp "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"
        fi

        # Copy tmux config
        if [[ -f "$DOTFILES_DIR/.tmux.conf" ]]; then
            cp "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
        fi

        log_success "Dotfiles installed!"
    else
        log_warning "Dotfiles directory not found"
    fi
}

# Main menu
show_menu() {
    echo ""
    echo "=================================="
    echo "   Linux Laptop Setup Script"
    echo "=================================="
    echo ""
    echo "1) Full setup (recommended)"
    echo "2) Update system"
    echo "3) Install essentials"
    echo "4) Install Docker"
    echo "5) Install dev tools"
    echo "6) Setup SSH key"
    echo "7) Configure Git"
    echo "8) Install Flatpak apps"
    echo "9) Setup dotfiles"
    echo "0) Exit"
    echo ""
}

# Full setup
full_setup() {
    update_system
    install_essentials
    install_docker
    install_dev_tools
    setup_ssh
    configure_git
    setup_dotfiles

    echo ""
    log_success "Full setup complete!"
    log_info "Please log out and back in for all changes to take effect."
}

# Main
main() {
    check_root
    detect_package_manager

    if [[ $# -eq 1 && $1 == "--full" ]]; then
        full_setup
        exit 0
    fi

    while true; do
        show_menu
        read -rp "Select option: " choice

        case $choice in
            1) full_setup ;;
            2) update_system ;;
            3) install_essentials ;;
            4) install_docker ;;
            5) install_dev_tools ;;
            6) setup_ssh ;;
            7) configure_git ;;
            8) install_flatpak_apps ;;
            9) setup_dotfiles ;;
            0) log_info "Goodbye!"; exit 0 ;;
            *) log_error "Invalid option" ;;
        esac
    done
}

main "$@"
