# Getting Started

This guide will help you set up the homelab infrastructure from scratch.

## Prerequisites

- Proxmox VE installed on bare metal
- TrueNAS (or another NAS solution) for storage
- A VM or LXC container for Docker
- Docker and Docker Compose installed

## Initial Setup

### 1. Prepare the Docker Host

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER

# Install Docker Compose plugin
sudo apt install docker-compose-plugin
```

### 2. Create Directory Structure

```bash
# Config directory
sudo mkdir -p /opt/docker/config

# Media directories (adjust paths for your NAS mounts)
sudo mkdir -p /mnt/media/{tv,movies}
sudo mkdir -p /mnt/downloads

# Set permissions
sudo chown -R 1000:1000 /opt/docker/config
sudo chown -R 1000:1000 /mnt/media
sudo chown -R 1000:1000 /mnt/downloads
```

### 3. Mount NAS Shares

Add to `/etc/fstab`:

```fstab
# NFS mounts from TrueNAS
truenas.local:/mnt/pool/media    /mnt/media      nfs     defaults    0 0
truenas.local:/mnt/pool/downloads /mnt/downloads  nfs     defaults    0 0
```

Then mount:
```bash
sudo mount -a
```

### 4. Deploy Services

Start with the stacks you need:

```bash
# Clone this repo
git clone https://github.com/Logan-Sahagun/Logan-Sahagun.git
cd Logan-Sahagun/homelab

# Media stack
cd docker-compose/media
cp .env.example .env
# Edit .env with your paths
docker compose up -d

# Monitoring stack
cd ../monitoring
cp .env.example .env
docker compose up -d

# Repeat for other stacks as needed
```

## Post-Setup Configuration

### Jellyfin
1. Access at `http://server-ip:8096`
2. Create admin account
3. Add media libraries pointing to `/data/tv` and `/data/movies`

### Sonarr/Radarr
1. Access Sonarr at `http://server-ip:8989`
2. Access Radarr at `http://server-ip:7878`
3. Configure download client (qBittorrent)
4. Add root folders and quality profiles

### Grafana
1. Access at `http://server-ip:3000`
2. Add Prometheus data source: `http://prometheus:9090`
3. Import dashboards (Node Exporter: 1860, Docker: 893)

### Uptime Kuma
1. Access at `http://server-ip:3001`
2. Create admin account
3. Add monitors for all your services

## Networking Tips

- Use Traefik for reverse proxy and automatic SSL
- Consider Tailscale or WireGuard for remote access
- Set up AdGuard Home for DNS and ad blocking

## Backup Strategy

- Docker configs: `/opt/docker/config` - backup regularly
- Database dumps: Set up automated backups
- Use TrueNAS snapshots for media storage
