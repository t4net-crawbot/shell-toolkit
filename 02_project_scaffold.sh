#!/usr/bin/env bash
# project-scaffold.sh — Create a new project with standard dirs and git init
# Usage: ./project-scaffold.sh my-project [go|node|python]
set -euo pipefail

if [ $# -eq 0 ]; then
  echo "Usage: $0 <project-name> [go|node|python]"
  exit 1
fi

NAME="$1"
TYPE="${2:-generic}"

mkdir -p "$NAME"/{src,docs,tests}
cd "$NAME"

case "$TYPE" in
  go)
    go mod init "$NAME"
    mkdir -p cmd/"$NAME"
    ;;
  node)
    npm init -y
    mkdir -p lib
    ;;
  python)
    python3 -m venv .venv
    touch requirements.txt
    ;;
esac

git init
echo "# $NAME" > README.md
echo "node_modules/\n.venv/\n*.pyc\n.env" > .gitignore
git add -A && git commit -m "init: scaffold $NAME ($TYPE)"

echo "✅ Created $NAME ($TYPE)"
