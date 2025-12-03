# Logan's Homelab

My self-hosted infrastructure running on Proxmox, TrueNAS, and Docker.

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         Proxmox VE                          │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │   TrueNAS   │  │  Docker VM  │  │   Other VMs/LXCs    │  │
│  │   (NAS)     │  │  30+ ctrs   │  │                     │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

## Services

### Media Stack
- **Jellyfin** - Media streaming server
- **Sonarr** - TV show management
- **Radarr** - Movie management
- **Bazarr** - Subtitle management
- **Prowlarr** - Indexer management
- **qBittorrent** - Download client

### Productivity
- **Nextcloud** - File sync and collaboration
- **Obsidian** - Note-taking (local + sync)

### Monitoring
- **Grafana** - Dashboards and visualization
- **Prometheus** - Metrics collection
- **Uptime Kuma** - Service uptime monitoring

### AI/ML
- **Ollama** - Local LLM runner
- **Open WebUI** - Chat interface for Ollama

### Networking
- **Traefik** - Reverse proxy with automatic SSL
- **Pi-hole/AdGuard** - DNS and ad blocking

## Quick Start

1. Clone this repo
2. Copy `.env.example` to `.env` and configure
3. Start services:
   ```bash
   cd docker-compose/<stack>
   docker compose up -d
   ```

## Directory Structure

```
homelab/
├── docker-compose/     # Docker compose files by category
│   ├── media/          # Jellyfin, *arr stack
│   ├── monitoring/     # Grafana, Prometheus, Uptime Kuma
│   ├── productivity/   # Nextcloud, etc.
│   ├── ai/             # Ollama, Open WebUI
│   └── networking/     # Traefik, DNS
├── scripts/            # Automation scripts
└── docs/               # Additional documentation
```

## License

MIT - Feel free to use and adapt for your own homelab!
