#!/usr/bin/env bash
# Android / Termux Health & Status Checker for OpenClaw
# Author: rotateman

echo "=== Android AI Agent Health Check ==="
echo "Date: $(date -u)"
echo ""
echo "[1] Disk Usage:"
df -h / /storage/emulated/0 2>/dev/null || df -h
echo ""
echo "[2] Memory Usage:"
free -m
echo ""
echo "[3] Process Status (OpenClaw / Node):"
pgrep -af node || echo "No node process found"
echo ""
echo "=== Health Check Complete ==="
