#!/usr/bin/env bash
# tail_multi.sh — Tail multiple files with labels
# Usage: ./tail_multi.sh file1.log file2.log ...

set -euo pipefail

[ $# -eq 0 ] && { echo "Usage: $0 <file1> [file2] ..."; exit 1; }

for f in "$@"; do
    [ -f "$f" ] || { echo "Warning: $f not found, skipping" >&2; continue; }
done

# Use multitail if available, otherwise fall back to tail with labels
if command -v multitail &>/dev/null; then
    multitail "$@"
else
    echo "💡 Tip: install 'multitail' for a better experience"
    echo "   Falling back to labeled tail..."
    echo ""
    tail -f "$@" 2>/dev/null | while read -r line; do
        echo "$line"
    done
fi
