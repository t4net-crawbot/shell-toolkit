#!/usr/bin/env bash
# port-check.sh — Check what's listening on a port (or all ports)
# Usage: ./port-check.sh [port_number]
set -euo pipefail

if [ $# -eq 1 ]; then
  PORT="$1"
  echo "Processes on port $PORT:"
  lsof -i ":$PORT" 2>/dev/null || ss -lptn "sport = :$PORT" 2>/dev/null || echo "Nothing found on port $PORT"
else
  echo "All listening ports:"
  echo "PROTO  PORT     PID    PROCESS"
  ss -lptn 2>/dev/null | awk 'NR>1 {print $1, $4, $6, $7}' | column -t || lsof -i -P -n | grep LISTEN
fi
