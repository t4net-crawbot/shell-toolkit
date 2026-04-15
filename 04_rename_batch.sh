#!/usr/bin/env bash
# rename-batch.sh — Batch rename files using a pattern
# Usage: ./rename-batch.sh <find-pattern> <replace-pattern> <glob>
# Example: ./rename-batch.sh "IMG_" "vacation_" "*.jpg"
set -euo pipefail

if [ $# -lt 3 ]; then
  echo "Usage: $0 <find> <replace> <glob>"
  echo "Example: $0 'IMG_' 'vacation_' '*.jpg'"
  exit 1
fi

FIND="$1"
REPLACE="$2"
GLOB="$3"
COUNT=0

for file in $GLOB; do
  [ -f "$file" ] || continue
  NEW="${file//$FIND/$REPLACE}"
  if [ "$file" != "$NEW" ]; then
    mv -n "$file" "$NEW"
    echo "  $file → $NEW"
    ((COUNT++))
  fi
done

echo "✅ Renamed $COUNT files"
