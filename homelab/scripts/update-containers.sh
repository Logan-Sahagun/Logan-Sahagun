#!/bin/bash
# Update all Docker containers to latest images

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

COMPOSE_DIRS=(
    "/home/user/Logan-Sahagun/homelab/docker-compose/media"
    "/home/user/Logan-Sahagun/homelab/docker-compose/monitoring"
    "/home/user/Logan-Sahagun/homelab/docker-compose/productivity"
    "/home/user/Logan-Sahagun/homelab/docker-compose/ai"
    "/home/user/Logan-Sahagun/homelab/docker-compose/networking"
)

echo -e "${GREEN}=== Docker Container Update Script ===${NC}\n"

for dir in "${COMPOSE_DIRS[@]}"; do
    if [ -f "$dir/docker-compose.yml" ]; then
        echo -e "${YELLOW}Updating: $dir${NC}"
        cd "$dir"

        # Pull latest images
        docker compose pull

        # Recreate containers with new images
        docker compose up -d --remove-orphans

        echo -e "${GREEN}Updated: $dir${NC}\n"
    else
        echo -e "${RED}Skipping (no compose file): $dir${NC}\n"
    fi
done

# Clean up old images
echo -e "${YELLOW}Cleaning up unused images...${NC}"
docker image prune -f

# Show running containers
echo -e "\n${GREEN}Currently running containers:${NC}"
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}"

echo -e "\n${GREEN}Update complete!${NC}"
