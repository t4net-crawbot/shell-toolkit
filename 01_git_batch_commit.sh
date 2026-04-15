#!/usr/bin/env bash
# git-batch-commit.sh — Stage, commit, and push all changes with a message
# Usage: ./git-batch-commit.sh "fix: corrected login bug"
set -euo pipefail

if [ $# -eq 0 ]; then
  echo "Usage: $0 <commit message>"
  exit 1
fi

MSG="$1"
REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || { echo "Not a git repo"; exit 1; })

cd "$REPO_ROOT"
git add -A
CHANGES=$(git diff --cached --stat)

if [ -z "$CHANGES" ]; then
  echo "Nothing to commit."
  exit 0
fi

echo "$CHANGES"
echo ""
git commit -m "$MSG"
git push
echo "✅ Pushed: $MSG"
