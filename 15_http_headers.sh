#!/usr/bin/env bash
# http_headers.sh — Quick HTTP header check with timing
# Usage: ./http_headers.sh <url> [method]

set -euo pipefail

URL="${1:?Usage: $0 <url> [method]}"
METHOD="${2:-GET}"

echo "Request: $METHOD $URL"
echo "============================"

curl -sS -o /dev/null -D - -w "\n\nDNS:        %{time_namelookup}s\nConnect:    %{time_connect}s\nTLS:        %{time_appconnect}s\nTTFB:       %{time_starttransfer}s\nTotal:      %{time_total}s\nSize:       %{size_download} bytes\nHTTP Code:  %{http_code}\n" -X "$METHOD" "$URL"
