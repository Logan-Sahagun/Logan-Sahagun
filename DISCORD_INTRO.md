# Discord Intro - Logan's Website & Homelab Stack

*Copy and paste the section below into Discord:*

---

## Hey everyone! Here's a quick tour of my website and home server setup

I've been working on building my own personal cloud and media server from scratch. Think of it like having my own Netflix, Google Drive, and smart home all running from my house. Here's the breakdown:

### The Foundation - My Home Server

**Proxmox** (The Brain)
> This is like the operating system for my entire server. It lets me run multiple "virtual computers" on one physical machine - so I can have different systems for different purposes all running at once.

**TrueNAS** (The Storage)
> This is where all my files live - think of it as my personal cloud storage. Movies, photos, documents - all safely backed up and accessible from anywhere.

**Docker** (The App Runner)
> Docker lets me run 30+ different apps/services in isolated "containers." Each one does something specific, and they all work together.

---

### What I Can Do With This Setup

**Media & Entertainment**
- **Jellyfin** - My personal Netflix. Stream movies and TV shows to any device in my house (or remotely!)
- **Sonarr** - Automatically organizes and manages TV shows
- **Radarr** - Same thing but for movies
- **Bazarr** - Automatically downloads subtitles for everything

**Productivity & Files**
- **Nextcloud** - My own Google Drive/Dropbox. Files, photos, calendar, contacts - all private and under my control
- **Obsidian** - Where I keep notes and documentation

**Monitoring & Dashboards**
- **Grafana** - Beautiful dashboards showing server stats, network traffic, and more
- **Prometheus** - Collects all the data that powers those dashboards
- **Uptime Kuma** - Alerts me if anything goes down

**AI Stuff**
- **Ollama + Open WebUI** - Running AI models locally on my own hardware (like ChatGPT but private and free!)

---

### Why Do This?

**Privacy** - My data stays on my hardware, not someone else's servers

**Learning** - This has taught me networking, Linux, automation, and so much more

**Cost** - After the initial hardware investment, most of this is free to run

**Control** - No subscriptions, no limits, no company deciding what I can access

---

### The Website

**logansahagun.com** is coming soon! It'll be hosted on this same infrastructure - a place to share projects, document what I'm learning, and connect with others in the homelab community.

---

*If you have questions or want me to set something up for you, just ask! Always happy to help friends and family get started with self-hosting.*

---

## Quick Reference (For the Tech-Curious)

```
Infrastructure:
├── Proxmox (Type 1 Hypervisor)
│   ├── TrueNAS VM (ZFS Storage)
│   └── Docker VM (30+ containers)
│
├── Media Stack:
│   ├── Jellyfin (Media Server)
│   ├── Sonarr (TV Management)
│   ├── Radarr (Movie Management)
│   └── Bazarr (Subtitles)
│
├── Productivity:
│   ├── Nextcloud (Cloud Storage)
│   └── Obsidian (Notes)
│
├── Monitoring:
│   ├── Grafana (Dashboards)
│   ├── Prometheus (Metrics)
│   └── Uptime Kuma (Availability)
│
└── AI:
    └── Ollama + Open WebUI (Local LLMs)
```

---

*Built with love, curiosity, and way too many late nights troubleshooting.*
