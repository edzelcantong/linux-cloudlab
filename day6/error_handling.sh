#!/bin/bash
# Day 6 - Error Handling

# Exit immediately if any command fails
set -e

# Function to log messages with timestamp
log() {
    echo "[$(date '+%H:%M:%S')] $1"
}

# Function to handle errors
error_exit() {
    echo "❌ ERROR: $1"
    echo "Script failed at line $2"
    exit 1
}

# Check if a directory exists, create if not
setup_backup_dir() {
    DIR="/tmp/mybackup"
    if [ -d "$DIR" ]; then
        log "Backup directory already exists: $DIR"
    else
        log "Creating backup directory..."
        mkdir -p "$DIR" || error_exit "Failed to create $DIR" $LINENO
        log "✅ Backup directory created"
    fi
}

# Backup a file safely
backup_file() {
    SOURCE="$1"
    DEST="/tmp/mybackup/$(basename $SOURCE).bak"

    if [ ! -f "$SOURCE" ]; then
        error_exit "Source file not found: $SOURCE" $LINENO
    fi

    cp "$SOURCE" "$DEST" || error_exit "Backup failed" $LINENO
    log "✅ Backed up: $SOURCE → $DEST"
}

# --- Main ---
log "Starting backup script..."
setup_backup_dir
backup_file ~/cloudlab/day6/hello.sh
backup_file ~/cloudlab/day6/functions.sh
backup_file ~/cloudlab/day6/loops.sh
log "✅ All backups complete"
ls /tmp/mybackup/

