#!/bin/bash
# Local backup script to pull data from Oracle Cloud
REMOTE_USER="ubuntu"
REMOTE_IP="84.8.153.131"
REMOTE_DIR="/opt/minecraft-library/"
LOCAL_DIR="/mnt/c/Users/thirr/Backups/Minecraft/Library"
KEY_PATH="~/.ssh/id_minecraft"

# Use rsync to only download changes (saves bandwidth/time)
rsync -avz -e "ssh -i $KEY_PATH" $REMOTE_USER@$REMOTE_IP:$REMOTE_DIR $LOCAL_DIR

echo "Backup completed at $(date)"
