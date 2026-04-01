#!/bin/bash
# Backup Docker configs to a tar archive

set -e

# Configuration
CONFIG_DIR="/opt/docker/config"
BACKUP_DIR="/mnt/backups/docker"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="docker-configs-${DATE}.tar.gz"
RETENTION_DAYS=30

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}Starting Docker config backup...${NC}"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Create the backup
echo "Creating backup: $BACKUP_FILE"
tar -czf "${BACKUP_DIR}/${BACKUP_FILE}" -C "$(dirname $CONFIG_DIR)" "$(basename $CONFIG_DIR)"

# Calculate size
SIZE=$(du -h "${BACKUP_DIR}/${BACKUP_FILE}" | cut -f1)
echo -e "${GREEN}Backup complete: ${BACKUP_FILE} (${SIZE})${NC}"

# Clean up old backups
echo -e "${YELLOW}Cleaning up backups older than ${RETENTION_DAYS} days...${NC}"
find "$BACKUP_DIR" -name "docker-configs-*.tar.gz" -mtime +$RETENTION_DAYS -delete

# List recent backups
echo -e "\n${GREEN}Recent backups:${NC}"
ls -lh "$BACKUP_DIR" | tail -5

echo -e "\n${GREEN}Backup completed successfully!${NC}"
