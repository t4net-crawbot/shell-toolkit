#!/usr/bin/env bash
# ip_info.sh — Quick public IP and geolocation info
# Usage: ./ip_info.sh [ip_address]

set -euo pipefail

TARGET="${1:-}"

if [ -z "$TARGET" ]; then
    echo "🌐 Your Public IP Info"
    TARGET=$(curl -sS ifconfig.me 2>/dev/null || curl -sS icanhazip.com 2>/dev/null)
    echo "IP: $TARGET"
else
    echo "🌐 IP Info: $TARGET"
fi

echo "========================"
curl -sS "http://ip-api.com/json/$TARGET" 2>/dev/null | python3 -m json.tool 2>/dev/null \
    || curl -sS "http://ip-api.com/json/$TARGET" 2>/dev/null
