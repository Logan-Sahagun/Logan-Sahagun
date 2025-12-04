#!/bin/bash
#
# Home Directory Backup Script
# Creates a compressed backup of important home directories
#

set -e

BACKUP_DIR="${1:-$HOME/backups}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="home_backup_$TIMESTAMP.tar.gz"

# Directories to backup
BACKUP_DIRS=(
    ".config"
    ".ssh"
    ".bashrc"
    ".bash_aliases"
    ".vimrc"
    ".tmux.conf"
    ".gitconfig"
    "Documents"
    "Projects"
)

echo "=================================="
echo "       Home Directory Backup"
echo "=================================="
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo "Backup location: $BACKUP_DIR/$BACKUP_NAME"
echo ""

# Build the tar command with existing directories only
EXISTING_DIRS=()
for dir in "${BACKUP_DIRS[@]}"; do
    if [[ -e "$HOME/$dir" ]]; then
        EXISTING_DIRS+=("$dir")
        echo "Including: $dir"
    fi
done

echo ""
echo "Creating backup..."

# Create the backup
cd "$HOME"
tar -czf "$BACKUP_DIR/$BACKUP_NAME" "${EXISTING_DIRS[@]}" 2>/dev/null

# Show result
SIZE=$(du -h "$BACKUP_DIR/$BACKUP_NAME" | cut -f1)
echo ""
echo "Backup complete!"
echo "File: $BACKUP_DIR/$BACKUP_NAME"
echo "Size: $SIZE"

# Cleanup old backups (keep last 5)
echo ""
echo "Cleaning old backups (keeping last 5)..."
cd "$BACKUP_DIR"
ls -t home_backup_*.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm -f

echo "Done!"
