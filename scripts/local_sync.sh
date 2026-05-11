#!/bin/bash
REMOTE_USER="ubuntu"
REMOTE_IP="84.8.153.131"
KEY_PATH="~/.ssh/id_minecraft"

# Target the specific library root
REMOTE_DIR="/opt/minecraft-library/"
LOCAL_DIR="/mnt/c/Users/thirr/Backups/Minecraft/Library/"

# Use --exclude to skip the heavy/unnecessary stuff
# --no-perms/--no-owner fixes the "Code 23" error on Windows mounts
rsync -rtzv --progress -e "ssh -i $KEY_PATH" \
    --rsync-path="sudo rsync" \
    --exclude='mods/' \
    --exclude='libraries/' \
    --exclude='.cache/' \
    --exclude='backups/' \
    --exclude='*.jar' \
    --no-perms --no-owner --no-group \
    --omit-dir-times --no-links \
    "$REMOTE_USER@$REMOTE_IP:$REMOTE_DIR" "$LOCAL_DIR"

echo "Backup completed at $(date)"
