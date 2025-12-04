#!/bin/bash
#
# System Information Script
# Displays useful system information
#

echo "=================================="
echo "       System Information"
echo "=================================="
echo ""

# OS Info
echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
echo "Kernel: $(uname -r)"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo ""

# Hardware
echo "CPU: $(grep "model name" /proc/cpuinfo | head -1 | cut -d':' -f2 | xargs)"
echo "Cores: $(nproc)"
echo "Memory: $(free -h | awk '/^Mem:/ {print $2}')"
echo ""

# Disk Usage
echo "Disk Usage:"
df -h / | tail -1 | awk '{print "  Root: " $3 " / " $2 " (" $5 " used)"}'
echo ""

# Network
echo "IP Addresses:"
ip -4 addr show | grep inet | grep -v 127.0.0.1 | awk '{print "  " $NF ": " $2}'
echo ""

# Docker (if installed)
if command -v docker &> /dev/null; then
    echo "Docker:"
    echo "  Containers: $(docker ps -q | wc -l) running / $(docker ps -aq | wc -l) total"
    echo "  Images: $(docker images -q | wc -l)"
fi
