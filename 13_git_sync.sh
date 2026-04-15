#!/usr/bin/env bash
# git_sync.sh — Sync all git repos under a directory
# Usage: ./git_sync.sh [parent_directory]

set -euo pipefail

PARENT="${1:-.}"
FOUND=0

echo "🔄 Scanning $PARENT for git repos..."
echo ""

for dir in "$PARENT"/*/; do
    [ -d "$dir/.git" ] || continue
    FOUND=$((FOUND + 1))
    REPO=$(basename "$dir")
    echo "--- $REPO ---"
    cd "$dir"
    
    BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
    echo "  Branch: $BRANCH"
    
    CHANGES=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
    if [ "$CHANGES" -gt 0 ]; then
        echo "  ⚠️  $CHANGES uncommitted changes — skipping pull"
    else
        git pull --ff-only 2>/dev/null && echo "  ✅ Up to date" || echo "  ⚠️  Pull failed (diverged?)"
    fi
    
    cd - >/dev/null
    echo ""
done

echo "Scanned $FOUND repos"
