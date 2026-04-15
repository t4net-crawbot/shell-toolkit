#!/usr/bin/env bash
# password_gen.sh — Generate secure random passwords
# Usage: ./password_gen.sh [length] [count]

set -euo pipefail

LENGTH="${1:-16}"
COUNT="${2:-5}"

echo "🔐 Generating $COUNT passwords ($LENGTH chars each)"
echo "=================================================="

for i in $(seq 1 "$COUNT"); do
    PASSWORD=$(openssl rand -base64 48 | tr -dc 'A-Za-z0-9!@#$%^&*()-_=' | head -c "$LENGTH")
    echo "  $PASSWORD"
done

echo ""
echo "Done. Pick one and store it in a password manager!"
