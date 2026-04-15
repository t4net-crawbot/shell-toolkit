#!/usr/bin/env bash
# git-clean-branches.sh — Delete local branches already merged into main
# Usage: ./git-clean-branches.sh [main-branch-name]
set -euo pipefail

MAIN="${1:-main}"
REMOTE="${2:-origin}"

echo "Fetching from $REMOTE..."
git fetch "$REMOTE" --prune

echo ""
echo "Merged branches (safe to delete):"
git branch --merged "$MAIN" | grep -v "^\*\|$MAIN" || echo "  (none)"

echo ""
read -rp "Delete these branches? [y/N] " CONFIRM
[ "$CONFIRM" = "y" ] || { echo "Aborted."; exit 0; }

git branch --merged "$MAIN" | grep -v "^\*\|$MAIN" | xargs -r git branch -d
echo "✅ Cleaned up merged branches"
