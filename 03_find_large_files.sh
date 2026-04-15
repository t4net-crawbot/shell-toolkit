#!/usr/bin/env bash
# find-large-files.sh — Find the N largest files under a directory
# Usage: ./find-large-files.sh [directory] [count]
set -euo pipefail

DIR="${1:-.}"
COUNT="${2:-20}"

echo "Top $COUNT largest files in $DIR:"
echo "-----------------------------------"
du -ah "$DIR" 2>/dev/null | sort -rh | head -n "$COUNT"
echo ""
echo "Total size:"
du -sh "$DIR"
