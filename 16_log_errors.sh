#!/usr/bin/env bash
# log_errors.sh — Extract and summarize errors from log files
# Usage: ./log_errors.sh <logfile> [lines]

set -euo pipefail

LOG="${1:?Usage: $0 <logfile> [lines]}"
LINES="${2:-50}"

echo "🔍 Error Summary: $LOG"
echo "========================"

echo ""
echo "Error count by type:"
grep -iE '(error|fatal|critical|exception|panic)' "$LOG" 2>/dev/null \
    | sed 's/.*\(error[^:]*\|fatal[^:]*\|critical[^:]*\|exception[^:]*\|panic[^:]*\).*/\1/i' \
    | sort | uniq -c | sort -rn | head -20

echo ""
echo "Last $LINES error lines:"
grep -iE '(error|fatal|critical|exception)' "$LOG" 2>/dev/null | tail -n "$LINES"
