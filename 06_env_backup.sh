#!/usr/bin/env bash
# env-backup.sh — Backup .env files securely (redact values, keep keys)
# Usage: ./env-backup.sh [directory] > .env.template
set -euo pipefail

DIR="${1:-.}"
shift 2>/dev/null || true

echo "# Environment template — generated $(date +%Y-%m-%d)"
echo "# Fill in values before using"
echo ""

find "$DIR" -name ".env*" -not -name ".env.template" -not -name ".env.example" | sort | while read -r file; do
  echo "# From: $file"
  while IFS='=' read -r key value; do
    # Skip comments and empty lines
    [[ "$key" =~ ^#.*$ ]] && continue
    [ -z "$key" ] && continue
    echo "$key="
  done < "$file"
  echo ""
done
