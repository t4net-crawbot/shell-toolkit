#!/usr/bin/env bash
# csv_summary.sh — Quick CSV file summary
# Usage: ./csv_summary.sh file.csv

set -euo pipefail

FILE="${1:?Usage: $0 <file.csv>}"
[ -f "$FILE" ] || { echo "Error: $FILE not found" >&2; exit 1; }

LINES=$(wc -l < "$FILE")
HEADER=$(head -1 "$FILE")
COLS=$(echo "$HEADER" | awk -F',' '{print NF}')

echo "📊 CSV Summary: $FILE"
echo "======================="
echo "Rows:    $((LINES - 1)) (excluding header)"
echo "Columns: $COLS"
echo ""
echo "Headers:"
echo "$HEADER" | tr ',' '\n' | nl
echo ""
echo "First 5 rows:"
head -6 "$FILE" | column -t -s',' 2>/dev/null || head -6 "$FILE"
