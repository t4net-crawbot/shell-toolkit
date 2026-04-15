#!/usr/bin/env bash
# git_stats.sh — Contributor stats for a git repo
# Usage: ./git_stats.sh [repo_path]

set -euo pipefail

REPO="${1:-.}"
[ -d "$REPO/.git" ] || { echo "Error: $REPO is not a git repo" >&2; exit 1; }

cd "$REPO"

echo "📈 Git Stats: $(basename "$(pwd)")"
echo "================================"

TOTAL=$(git rev-list --count HEAD 2>/dev/null)
echo "Total commits: $TOTAL"
echo ""

echo "Top contributors:"
git shortlog -sn --all 2>/dev/null | head -10

echo ""
echo "Activity by day of week:"
git log --format="%ad" --date=format="%A" 2>/dev/null | sort | uniq -c | sort -rn

echo ""
echo "Files changed in last 30 days:"
RECENT=$(git log --since="30 days ago" --oneline 2>/dev/null | wc -l)
echo "  $RECENT commits"

echo ""
echo "Largest files:"
git ls-files -z 2>/dev/null | xargs -0 du -sh 2>/dev/null | sort -rh | head -10
