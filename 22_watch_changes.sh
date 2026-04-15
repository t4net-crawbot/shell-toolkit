#!/usr/bin/env bash
# watch_changes.sh — Watch a directory for file changes
# Usage: ./watch_changes.sh [directory] [interval_seconds]

set -euo pipefail

DIR="${1:-.}"
INTERVAL="${2:-2}"

echo "👁️  Watching $DIR for changes (every ${INTERVAL}s)..."
echo "Press Ctrl+C to stop"
echo ""

PREV=$(find "$DIR" -type f -newer /proc/self -exec stat --format='%Y %n' {} \; 2>/dev/null | sort)

while true; do
    sleep "$INTERVAL"
    CURRENT=$(find "$DIR" -type f -newer /proc/self -exec stat --format='%Y %n' {} \; 2>/dev/null | sort)
    
    DIFF=$(diff <(echo "$PREV") <(echo "$CURRENT") 2>/dev/null || true)
    
    if [ -n "$DIFF" ]; then
        echo "--- $(date '+%H:%M:%S') ---"
        echo "$DIFF" | grep '^>' | while read -r _ ts file; do
            echo "  MODIFIED: $file"
        done
        echo "$DIFF" | grep '^<' | sed 's/^</  REMOVED:/' | cut -d' ' -f3-
        NEW=$(echo "$DIFF" | grep '^>' | wc -l)
        OLD=$(echo "$DIFF" | grep '^<' | wc -l)
        PREV="$CURRENT"
    fi
done
