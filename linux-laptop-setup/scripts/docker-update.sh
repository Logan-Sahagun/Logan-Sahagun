#!/bin/bash
#
# Docker Container Update Script
# Updates all running Docker containers
#

set -e

echo "=================================="
echo "    Docker Container Updater"
echo "=================================="
echo ""

if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed"
    exit 1
fi

# Get all running containers
CONTAINERS=$(docker ps --format "{{.Names}}")

if [[ -z "$CONTAINERS" ]]; then
    echo "No running containers found."
    exit 0
fi

echo "Running containers:"
echo "$CONTAINERS" | while read -r name; do
    echo "  - $name"
done
echo ""

# Pull new images
echo "Pulling latest images..."
docker images --format "{{.Repository}}:{{.Tag}}" | grep -v "<none>" | sort -u | while read -r image; do
    echo "Pulling $image..."
    docker pull "$image" || true
done

echo ""
echo "Update complete!"
echo ""
echo "Note: You may need to recreate containers to use the new images."
echo "If using docker-compose, run: docker-compose up -d"
