#!/usr/bin/env bash
# speed_test.sh — Simple HTTP download speed test
# Usage: ./speed_test.sh [test_file_url]

set -euo pipefail

URL="${1:-http://speedtest.tele2.net/10MB.zip}"
TMPFILE=$(mktemp)

echo "Testing download speed from: $URL"
echo ""

START=$(date +%s%N)
curl -sS -o "$TMPFILE" "$URL" 2>/dev/null
END=$(date +%s%N)

SIZE=$(stat -f%z "$TMPFILE" 2>/dev/null || stat -c%s "$TMPFILE" 2>/dev/null)
ELAPTED_MS=$(( (END - START) / 1000000 ))

if [ "$ELAPSED_MS" -eq 0 ]; then
    ELAPSED_MS=1
fi

SPEED_KB=$(( SIZE / ELAPTED_MS ))

rm -f "$TMPFILE"

echo "Downloaded: $(( SIZE / 1024 )) KB in ${ELAPTED_MS}ms"
echo "Speed: ~${SPEED_KB} KB/s ($(( SPEED_KB / 1024 )) MB/s)"
