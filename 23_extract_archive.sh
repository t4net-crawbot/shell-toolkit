#!/usr/bin/env bash
# extract_archive.sh — Extract any common archive format
# Usage: ./extract_archive.sh <archive_file>

set -euo pipefail

FILE="${1:?Usage: $0 <archive_file>}"
[ -f "$FILE" ] || { echo "Error: $FILE not found" >&2; exit 1; }

case "$FILE" in
    *.tar.bz2)   tar xjf "$FILE" ;;
    *.tar.gz)    tar xzf "$FILE" ;;
    *.tar.xz)    tar xJf "$FILE" ;;
    *.bz2)       bunzip2 "$FILE" ;;
    *.rar)       unrar x "$FILE" ;;
    *.gz)        gunzip "$FILE" ;;
    *.tar)       tar xf "$FILE" ;;
    *.tbz2)      tar xjf "$FILE" ;;
    *.tgz)       tar xzf "$FILE" ;;
    *.zip)       unzip "$FILE" ;;
    *.Z)         uncompress "$FILE" ;;
    *.7z)        7z x "$FILE" ;;
    *)           echo "Error: Unknown archive format for $FILE" >&2; exit 1 ;;
esac

echo "✅ Extracted: $FILE"
