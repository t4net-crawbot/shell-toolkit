#!/usr/bin/env bash
# port_scan.sh — Check which ports are open on localhost or a host
# Usage: ./port_scan.sh [host] [start_port] [end_port]

set -euo pipefail

HOST="${1:-localhost}"
START="${2:-1}"
END="${3:-1024}"

echo "🔎 Scanning $HOST ports $START-$END"
echo "=================================="

OPEN=0
for port in $(seq "$START" "$END"); do
    if (echo >/dev/tcp/"$HOST"/"$port") 2>/dev/null; then
        SERVICE=$(grep "\b${port}/" /etc/services 2>/dev/null | head -1 | awk '{print $1}' || echo "unknown")
        echo "  ✅ Port $port open ($SERVICE)"
        OPEN=$((OPEN + 1))
    fi
done

echo ""
echo "Found $OPEN open ports"
