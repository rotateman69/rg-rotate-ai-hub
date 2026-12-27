#!/usr/bin/env bash
# Android / Termux Log Rotator and Workspace Cleaner
# Author: rotateman

LOG_DIR="$HOME/.openclaw/workspace"
MAX_SIZE_MB=10

echo "=== Log Rotator Started ==="
find "$LOG_DIR" -name "*.log" -size +${MAX_SIZE_MB}M -exec truncate -s 0 {} \;
echo "Logs exceeding ${MAX_SIZE_MB}MB have been truncated."
echo "=== Log Rotator Complete ==="
