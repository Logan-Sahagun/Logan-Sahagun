# Mounting Nextcloud on Arch Linux

This guide explains how to mount your Nextcloud instance as a network drive on Arch Linux using WebDAV.

## Prerequisites

- Nextcloud server running (e.g., on your TrueNAS/Proxmox homelab)
- Arch Linux laptop/desktop
- Your Nextcloud credentials

## Installation

Install the `davfs2` package:

```bash
sudo pacman -S davfs2
```

## Configuration

### 1. Create Mount Point

```bash
sudo mkdir -p /mnt/nextcloud
```

### 2. Add Your User to davfs2 Group

This allows mounting without root:

```bash
sudo usermod -aG davfs2 $USER
```

**Log out and back in** for group changes to take effect.

### 3. Configure Credentials (Optional but Recommended)

Create a secrets file so you don't have to enter credentials each time:

```bash
mkdir -p ~/.davfs2
echo "https://YOUR_NEXTCLOUD_URL/remote.php/dav/files/USERNAME/ USERNAME PASSWORD" >> ~/.davfs2/secrets
chmod 600 ~/.davfs2/secrets
```

Replace:
- `YOUR_NEXTCLOUD_URL` - Your Nextcloud server URL (e.g., `nextcloud.local` or `192.168.1.100`)
- `USERNAME` - Your Nextcloud username
- `PASSWORD` - Your Nextcloud password or [App Password](#using-app-passwords)

### 4. Configure fstab for Persistent Mounting

Add this line to `/etc/fstab`:

```
https://YOUR_NEXTCLOUD_URL/remote.php/dav/files/USERNAME/ /mnt/nextcloud davfs user,noauto,_netdev 0 0
```

## Usage

### Manual Mount

```bash
# If configured in fstab with user option:
mount /mnt/nextcloud

# Or directly:
sudo mount -t davfs https://YOUR_NEXTCLOUD_URL/remote.php/dav/files/USERNAME/ /mnt/nextcloud
```

### Manual Unmount

```bash
umount /mnt/nextcloud
# or
fusermount -u /mnt/nextcloud
```

## Using App Passwords

For better security, use a Nextcloud App Password instead of your main password:

1. Log into Nextcloud web interface
2. Go to **Settings** > **Security**
3. Scroll to **Devices & sessions**
4. Enter a name (e.g., "Arch Laptop") and click **Create new app password**
5. Use this generated password in your secrets file

## Automount with systemd

Create a systemd service for automatic mounting:

```bash
sudo nano /etc/systemd/system/nextcloud-mount.service
```

Add:

```ini
[Unit]
Description=Mount Nextcloud WebDAV
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=/usr/bin/mount /mnt/nextcloud
ExecStop=/usr/bin/umount /mnt/nextcloud
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
```

Enable and start:

```bash
sudo systemctl daemon-reload
sudo systemctl enable nextcloud-mount.service
sudo systemctl start nextcloud-mount.service
```

## Troubleshooting

### Connection Refused / Timeout

- Check if Nextcloud server is reachable: `ping YOUR_NEXTCLOUD_URL`
- Verify the WebDAV URL is correct
- Check firewall rules on both client and server

### Certificate Errors (Self-Signed)

If using a self-signed certificate, add to `~/.davfs2/davfs2.conf`:

```
trust_server_cert /path/to/your/certificate.pem
```

Or to ignore certificate validation (less secure):

```
trust_server_cert /etc/davfs2/certs/YOUR_NEXTCLOUD_URL.pem
```

### Permission Denied

- Ensure your user is in the `davfs2` group
- Check that secrets file has correct permissions (`chmod 600`)
- Verify mount point permissions

### Slow Performance

WebDAV can be slower than native protocols. For better performance:

- Use `cache_size` option in davfs2.conf
- Consider mounting specific folders rather than the entire drive
- For large file operations, use the Nextcloud desktop client instead

## Alternative: Nextcloud Desktop Client

For a GUI experience with better sync capabilities:

```bash
# From AUR (using yay or paru)
yay -S nextcloud-client
```

The desktop client provides:
- Selective sync
- Automatic conflict resolution
- Better offline support
- System tray integration

## Quick Reference

| Command | Description |
|---------|-------------|
| `mount /mnt/nextcloud` | Mount Nextcloud drive |
| `umount /mnt/nextcloud` | Unmount Nextcloud drive |
| `systemctl status nextcloud-mount` | Check mount service status |
| `df -h /mnt/nextcloud` | Check mount and space |
