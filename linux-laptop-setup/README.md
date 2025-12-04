# Linux Laptop Setup

Automated setup scripts and configurations for my Linux laptop. One script to rule them all.

## Quick Start

```bash
git clone https://github.com/Logan-Sahagun/Logan-Sahagun.git
cd Logan-Sahagun/linux-laptop-setup
chmod +x setup.sh
./setup.sh
```

For a full unattended setup:

```bash
./setup.sh --full
```

## What's Included

### Main Setup Script

The `setup.sh` script provides an interactive menu to:

- Update system packages
- Install essential tools (git, curl, vim, htop, tmux, etc.)
- Install Docker and Docker Compose
- Install development tools (build tools, Python, Node.js)
- Generate SSH keys
- Configure Git
- Install Flatpak apps (Spotify, Discord, Obsidian, VS Code)
- Deploy dotfiles

### Utility Scripts

| Script | Description |
|--------|-------------|
| `scripts/system-info.sh` | Display system information (OS, CPU, memory, disk, network) |
| `scripts/cleanup.sh` | Clean package cache, logs, thumbnails, and Docker |
| `scripts/backup-home.sh` | Backup important home directories |
| `scripts/docker-update.sh` | Pull latest images for all running containers |

### Dotfiles

Pre-configured dotfiles for a productive terminal experience:

- `.bashrc` - Shell configuration with useful aliases and functions
- `.vimrc` - Vim configuration with sensible defaults
- `.tmux.conf` - Tmux configuration with better keybindings

### Aliases

The setup includes handy aliases for:

- **Git**: `gs`, `ga`, `gc`, `gp`, `gl`, `gd`
- **Docker**: `dps`, `dc`, `dexec`, `dlogs`, `dprune`
- **System**: `update`, `ports`, `myip`, `mem`, `disk`

## Supported Distributions

- Ubuntu / Debian (apt)
- Fedora (dnf)
- Arch Linux (pacman)

## Customization

1. Edit `dotfiles/` to customize your shell, vim, and tmux configs
2. Modify the package lists in `setup.sh` to add/remove software
3. Add your own scripts to `scripts/`

## File Structure

```
linux-laptop-setup/
├── setup.sh              # Main setup script
├── README.md
├── scripts/
│   ├── system-info.sh    # System information
│   ├── cleanup.sh        # System cleanup
│   ├── backup-home.sh    # Home directory backup
│   └── docker-update.sh  # Docker container updater
├── dotfiles/
│   ├── .bashrc           # Bash configuration
│   ├── .vimrc            # Vim configuration
│   └── .tmux.conf        # Tmux configuration
└── configs/
    └── aliases.sh        # Additional aliases
```

## License

MIT
