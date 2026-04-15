#!/usr/bin/env bash
# ssl_check.sh — Check SSL certificate expiry for a domain
# Usage: ./ssl_check.sh example.com [days_warning]

set -euo pipefail

DOMAIN="${1:?Usage: $0 <domain> [days_warning]}"
WARNING_DAYS="${2:-30}"

if ! echo | openssl s_client -servername "$DOMAIN" -connect "$DOMAIN":443 2>/dev/null | openssl x509 -noout -dates -subject 2>/dev/null; then
    echo "Error: Could not get cert for $DOMAIN" >&2
    exit 1
fi

EXPIRY=$(echo | openssl s_client -servername "$DOMAIN" -connect "$DOMAIN":443 2>/dev/null \
    | openssl x509 -noout -enddate 2>/dev/null \
    | cut -d= -f2)

EXPIRY_EPOCH=$(date -d "$EXPIRY" +%s 2>/dev/null || date -j -f "%b %d %T %Y %Z" "$EXPIRY" +%s 2>/dev/null)
NOW_EPOCH=$(date +%s)
DAYS_LEFT=$(( (EXPIRY_EPOCH - NOW_EPOCH) / 86400 ))

echo ""
echo "Days until expiry: $DAYS_LEFT"
if [ "$DAYS_LEFT" -lt "$WARNING_DAYS" ]; then
    echo "⚠️  WARNING: Certificate expires in $DAYS_LEFT days (threshold: $WARNING_DAYS)"
    exit 2
else
    echo "✅ Certificate is valid for $DAYS_LEFT more days"
fi
