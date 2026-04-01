# Proxmox Setup Guide

Notes and configuration for the Proxmox VE hypervisor.

## Post-Install Configuration

### Remove Enterprise Repository Warning

```bash
# Disable enterprise repo
sed -i 's/^deb/#deb/' /etc/apt/sources.list.d/pve-enterprise.list

# Add no-subscription repo
echo "deb http://download.proxmox.com/debian/pve bookworm pve-no-subscription" > /etc/apt/sources.list.d/pve-no-subscription.list

apt update && apt upgrade -y
```

### Enable IOMMU (for GPU Passthrough)

Edit `/etc/default/grub`:

```bash
# For Intel
GRUB_CMDLINE_LINUX_DEFAULT="quiet intel_iommu=on"

# For AMD
GRUB_CMDLINE_LINUX_DEFAULT="quiet amd_iommu=on"
```

Then update:
```bash
update-grub
reboot
```

### Verify IOMMU Groups

```bash
#!/bin/bash
for d in /sys/kernel/iommu_groups/*/devices/*; do
    n=${d#*/iommu_groups/*}; n=${n%%/*}
    printf 'IOMMU Group %s ' "$n"
    lspci -nns "${d##*/}"
done
```

## VM Configuration

### Docker VM Specs (Recommended)

- **CPU**: 4-8 cores (adjust based on host)
- **RAM**: 8-16 GB
- **Storage**: 100 GB (for Docker images/containers)
- **Network**: virtio driver, VLAN if needed

### TrueNAS VM/Hardware

- **CPU**: 2-4 cores
- **RAM**: 8+ GB (more for ZFS cache)
- **Storage**: Pass through HBA or individual disks
- **Network**: virtio or passthrough NIC

## Useful Commands

```bash
# List VMs
qm list

# Start/Stop VM
qm start <vmid>
qm stop <vmid>

# List containers
pct list

# Container console
pct enter <ctid>

# Check storage
pvesm status

# Cluster status (if clustered)
pvecm status
```

## Backup Configuration

Set up automated backups in Datacenter > Backup:

- **Schedule**: Daily at 2 AM
- **Selection**: All VMs and containers
- **Storage**: NFS share on TrueNAS
- **Retention**: Keep last 7 backups
- **Compression**: ZSTD (best ratio)

## Network Configuration

Example `/etc/network/interfaces`:

```
auto lo
iface lo inet loopback

auto eno1
iface eno1 inet manual

auto vmbr0
iface vmbr0 inet static
    address 192.168.1.10/24
    gateway 192.168.1.1
    bridge-ports eno1
    bridge-stp off
    bridge-fd 0

# VLAN for IoT (optional)
auto vmbr0.10
iface vmbr0.10 inet manual
```
