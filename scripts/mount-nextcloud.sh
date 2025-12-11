#!/bin/bash
#
# Nextcloud Mount Script for Arch Linux
# Usage: ./mount-nextcloud.sh [mount|umount|status]
#

# ============================================
# CONFIGURATION - Edit these values
# ============================================
NEXTCLOUD_URL="https://YOUR_NEXTCLOUD_URL"
NEXTCLOUD_USER="YOUR_USERNAME"
MOUNT_POINT="/mnt/nextcloud"
# ============================================

WEBDAV_URL="${NEXTCLOUD_URL}/remote.php/dav/files/${NEXTCLOUD_USER}/"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${GREEN}[+]${NC} $1"
}

print_error() {
    echo -e "${RED}[!]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[*]${NC} $1"
}

check_dependencies() {
    if ! command -v mount.davfs &> /dev/null; then
        print_error "davfs2 is not installed. Install with: sudo pacman -S davfs2"
        exit 1
    fi
}

check_mount_point() {
    if [ ! -d "$MOUNT_POINT" ]; then
        print_warning "Mount point doesn't exist. Creating $MOUNT_POINT..."
        sudo mkdir -p "$MOUNT_POINT"
    fi
}

is_mounted() {
    mountpoint -q "$MOUNT_POINT"
}

do_mount() {
    check_dependencies
    check_mount_point

    if is_mounted; then
        print_warning "Nextcloud is already mounted at $MOUNT_POINT"
        exit 0
    fi

    print_status "Mounting Nextcloud from $WEBDAV_URL..."

    if mount "$MOUNT_POINT" 2>/dev/null; then
        print_status "Successfully mounted Nextcloud at $MOUNT_POINT"
    else
        print_warning "Trying with sudo..."
        if sudo mount -t davfs "$WEBDAV_URL" "$MOUNT_POINT"; then
            print_status "Successfully mounted Nextcloud at $MOUNT_POINT"
        else
            print_error "Failed to mount Nextcloud"
            exit 1
        fi
    fi
}

do_umount() {
    if ! is_mounted; then
        print_warning "Nextcloud is not mounted"
        exit 0
    fi

    print_status "Unmounting Nextcloud..."

    if umount "$MOUNT_POINT" 2>/dev/null; then
        print_status "Successfully unmounted Nextcloud"
    else
        print_warning "Trying with sudo..."
        if sudo umount "$MOUNT_POINT"; then
            print_status "Successfully unmounted Nextcloud"
        else
            print_error "Failed to unmount. Try: sudo umount -l $MOUNT_POINT"
            exit 1
        fi
    fi
}

do_status() {
    echo "Nextcloud Mount Status"
    echo "======================"
    echo "URL: $WEBDAV_URL"
    echo "Mount Point: $MOUNT_POINT"
    echo ""

    if is_mounted; then
        print_status "Status: MOUNTED"
        echo ""
        df -h "$MOUNT_POINT"
    else
        print_warning "Status: NOT MOUNTED"
    fi
}

show_help() {
    echo "Nextcloud Mount Script"
    echo ""
    echo "Usage: $0 [command]"
    echo ""
    echo "Commands:"
    echo "  mount   - Mount Nextcloud drive"
    echo "  umount  - Unmount Nextcloud drive"
    echo "  status  - Show mount status"
    echo "  help    - Show this help message"
    echo ""
    echo "Configuration:"
    echo "  Edit the variables at the top of this script to set your"
    echo "  Nextcloud URL and username."
    echo ""
    echo "First-time setup:"
    echo "  1. sudo pacman -S davfs2"
    echo "  2. sudo usermod -aG davfs2 \$USER"
    echo "  3. Log out and back in"
    echo "  4. Configure credentials in ~/.davfs2/secrets"
}

# Main
case "${1:-status}" in
    mount)
        do_mount
        ;;
    umount|unmount)
        do_umount
        ;;
    status)
        do_status
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        print_error "Unknown command: $1"
        show_help
        exit 1
        ;;
esac
