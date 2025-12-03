#!/bin/bash
# Health check script for homelab services

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Services to check (name:port)
SERVICES=(
    "Jellyfin:8096"
    "Sonarr:8989"
    "Radarr:7878"
    "Prowlarr:9696"
    "qBittorrent:8080"
    "Grafana:3000"
    "Prometheus:9090"
    "Uptime Kuma:3001"
    "Nextcloud:8082"
    "Ollama:11434"
    "Open WebUI:3002"
)

HOST="${1:-localhost}"

echo -e "${GREEN}=== Homelab Health Check ===${NC}"
echo -e "Host: $HOST\n"

printf "%-20s %-10s %-15s\n" "SERVICE" "PORT" "STATUS"
printf "%-20s %-10s %-15s\n" "-------" "----" "------"

for service in "${SERVICES[@]}"; do
    name="${service%%:*}"
    port="${service##*:}"

    if nc -z -w 2 "$HOST" "$port" 2>/dev/null; then
        status="${GREEN}UP${NC}"
    else
        status="${RED}DOWN${NC}"
    fi

    printf "%-20s %-10s %b\n" "$name" "$port" "$status"
done

echo ""

# Docker stats
echo -e "${YELLOW}Docker Container Stats:${NC}"
docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" 2>/dev/null | head -15

echo ""

# Disk usage
echo -e "${YELLOW}Disk Usage:${NC}"
df -h / /mnt/media /mnt/downloads 2>/dev/null | grep -v "^Filesystem" | while read line; do
    usage=$(echo "$line" | awk '{print $5}' | tr -d '%')
    mount=$(echo "$line" | awk '{print $6}')
    size=$(echo "$line" | awk '{print $2}')
    used=$(echo "$line" | awk '{print $3}')

    if [ "$usage" -gt 90 ]; then
        color=$RED
    elif [ "$usage" -gt 75 ]; then
        color=$YELLOW
    else
        color=$GREEN
    fi

    printf "%s: %b%s%%%b (%s/%s)\n" "$mount" "$color" "$usage" "$NC" "$used" "$size"
done
