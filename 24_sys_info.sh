#!/usr/bin/env bash
# sys_info.sh — Quick system information summary
# Usage: ./sys_info.sh

set -euo pipefail

echo "🖥️  System Information"
echo "========================"
echo ""
echo "Host:      $(hostname)"
echo "OS:        $(uname -s) $(uname -r)"
echo "Arch:      $(uname -m)"
echo "Uptime:    $(uptime -p 2>/dev/null || uptime | awk -F'up ' '{print $2}' | awk -F',' '{print $1}')"
echo ""

if [ -f /proc/cpuinfo ]; then
    CPUS=$(grep -c ^processor /proc/cpuinfo)
    MODEL=$(grep "model name" /proc/cpuinfo | head -1 | cut -d: -f2 | xargs)
    echo "CPU:       $MODEL"
    echo "Cores:     $CPUS"
else
    echo "CPU:       $(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo 'Unknown')"
fi

echo ""

if [ -f /proc/meminfo ]; then
    TOTAL=$(awk '/MemTotal/ {printf "%.1f GB", $2/1024/1024}' /proc/meminfo)
    AVAIL=$(awk '/MemAvailable/ {printf "%.1f GB", $2/1024/1024}' /proc/meminfo)
    echo "Memory:    $AVAIL available / $TOTAL total"
else
    echo "Memory:    $(vm_stat 2>/dev/null | head -5 || echo 'Unknown')"
fi

echo ""
echo "Disk Usage:"
df -h / 2>/dev/null | tail -1 | awk '{printf "  / : %s used of %s (%s)\n", $3, $2, $5}'

echo ""
echo "Network:"
curl -sS --max-time 3 ifconfig.me 2>/dev/null && echo " (public IP)" || echo "  No internet connection detected"
