#!/usr/bin/env bash
# docker_clean.sh — Remove stopped containers, dangling images, and unused networks
# Usage: ./docker_clean.sh [--deep]

set -euo pipefail

echo "🧹 Docker Cleanup"
echo "=================="

echo ""
echo "Removing stopped containers..."
docker container prune -f 2>/dev/null || echo "  No containers to remove"

echo ""
echo "Removing dangling images..."
docker image prune -f 2>/dev/null || echo "  No images to remove"

echo ""
echo "Removing unused networks..."
docker network prune -f 2>/dev/null || echo "  No networks to remove"

if [ "${1:-}" = "--deep" ]; then
    echo ""
    echo "🔥 Deep clean: removing ALL unused images..."
    docker image prune -a -f 2>/dev/null || echo "  No images to remove"

    echo ""
    echo "Removing build cache..."
    docker builder prune -f 2>/dev/null || echo "  No build cache to remove"
fi

echo ""
echo "✅ Done! Reclaimed space:"
docker system df 2>/dev/null || true
