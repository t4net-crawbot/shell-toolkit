#!/usr/bin/env bash
# dir_stats.sh — Directory size breakdown — top N subdirectories
# Usage: ./dir_stats.sh [path] [top_n]

set -euo pipefail

PATH_ARG="${1:-.}"
TOP_N="${2:-15}"

echo "Top $TOP_N largest items in $PATH_ARG:"
echo "----------------------------------------"
du -sh "${PATH_ARG}"/* 2>/dev/null | sort -rh | head -n "$TOP_N"
echo ""
echo "Total: $(du -sh "$PATH_ARG" 2>/dev/null | cut -f1)"
