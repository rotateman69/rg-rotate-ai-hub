#!/usr/bin/env bash
# Android / Termux Automated Workspace Backup Utility
# Author: rotateman

BACKUP_DIR="$HOME/.openclaw_backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
TARGET_DIR="$HOME/.openclaw/workspace"

mkdir -p "$BACKUP_DIR"

echo "=== Starting Workspace Backup ==="
echo "Target: $TARGET_DIR"

if [ -d "$TARGET_DIR" ]; then
    tar -czf "$BACKUP_DIR/workspace_backup_$TIMESTAMP.tar.gz" -C "$HOME/.openclaw" workspace
    echo "Backup saved to: $BACKUP_DIR/workspace_backup_$TIMESTAMP.tar.gz"
else
    echo "Error: Workspace directory not found."
    exit 1
fi

echo "=== Backup Complete ==="
