#!/bin/bash
# Docker Cleanup Script
# Removes unused containers, images, and volumes

echo "============================================"
echo "   DOCKER CLEANUP - $(date)"
echo "============================================"

echo ""
echo "🐳 Before cleanup:"
echo "Containers: $(docker ps -aq | wc -l) total"
echo "Images:     $(docker images -q | wc -l) total"
echo "Volumes:    $(docker volume ls -q | wc -l) total"

echo ""
echo "🧹 Removing stopped containers..."
docker container prune -f

echo ""
echo "🧹 Removing unused images..."
docker image prune -f

echo ""
echo "🧹 Removing unused volumes..."
docker volume prune -f

echo ""
echo "🧹 Removing unused networks..."
docker network prune -f

echo ""
echo "✅ After cleanup:"
echo "Containers: $(docker ps -aq | wc -l) total"
echo "Images:     $(docker images -q | wc -l) total"
echo "Volumes:    $(docker volume ls -q | wc -l) total"
echo ""
echo "============================================"
echo "   CLEANUP COMPLETE!"
echo "============================================"
