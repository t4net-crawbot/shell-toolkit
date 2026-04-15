#!/usr/bin/env bash
# json_pretty.sh — Pretty-print JSON from file or stdin
# Usage: ./json_pretty.sh file.json OR cat file.json | ./json_pretty.sh

set -euo pipefail

if command -v python3 &>/dev/null; then
    PRETTY="python3 -m json.tool"
elif command -v jq &>/dev/null; then
    PRETTY="jq ."
else
    echo "Error: requires python3 or jq" >&2
    exit 1
fi

if [ $# -ge 1 ] && [ -f "$1" ]; then
    $PRETTY < "$1"
elif [ ! -t 0 ]; then
    $PRETTY
else
    echo "Usage: $0 <file.json> or pipe JSON via stdin"
    exit 1
fi
