#!/usr/bin/env bash
# Install shell-toolkit scripts to ~/.local/bin (or custom dir)
set -euo pipefail

DEST="${1:-$HOME/.local/bin}"

if [ ! -d "$DEST" ]; then
  mkdir -p "$DEST"
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
COUNT=0

for script in "$SCRIPT_DIR"/*.sh; do
  [ -f "$script" ] || continue
  NAME=$(basename "$script")
  cp "$script" "$DEST/$NAME"
  chmod +x "$DEST/$NAME"
  ((COUNT++))
done

echo "✅ Installed $COUNT scripts to $DEST"
echo "   Make sure $DEST is in your PATH"
