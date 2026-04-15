#!/usr/bin/env bash
# backup.sh — Simple tar.gz backup with timestamp
# Usage: ./backup.sh <source_dir> [destination_dir]

set -euo pipefail

SOURCE="${1:?Usage: $0 <source_dir> [destination_dir]}"
DEST="${2:-.}"

[ -d "$SOURCE" ] || { echo "Error: $SOURCE is not a directory" >&2; exit 1; }

NAME=$(basename "$SOURCE")
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE="${DEST}/${NAME}_backup_${TIMESTAMP}.tar.gz"

echo "📦 Backing up $SOURCE → $ARCHIVE"
tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$NAME" 2>/dev/null

SIZE=$(du -sh "$ARCHIVE" | cut -f1)
echo "✅ Done! Archive: $ARCHIVE ($SIZE)"
