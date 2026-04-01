#!/bin/bash

# =============================================
# backup.sh - Directory backup tool
# =============================================

mkdir -p backups logs

LOG_FILE="logs/backup.log"
timestamp=$(date '+%Y-%m-%d %H:%M:%S')

log_action() {
    echo "[$timestamp] $1" >> "$LOG_FILE"
}

echo "=== Backup Tool ==="

if [ $# -ne 1 ]; then
    echo "Usage: ./backup.sh <directory>"
    echo "Example: ./backup.sh ."
    log_action "ERROR: No directory provided"
    exit 1
fi

target_dir=$1

if [ ! -d "$target_dir" ]; then
    echo "Error: Directory '$target_dir' does not exist!"
    log_action "ERROR: Directory '$target_dir' does not exist"
    exit 1
fi

backup_name="backup_$(date '+%Y%m%d_%H%M%S').tar.gz"
backup_path="backups/$backup_name"

echo "Creating backup of '$target_dir' ..."
tar -czf "$backup_path" "$target_dir"

if [ $? -eq 0 ]; then
    echo "✅ Backup created successfully: $backup_name"
    log_action "Backup created: $backup_name (of directory: $target_dir)"
else
    echo "❌ Backup failed!"
    log_action "ERROR: Backup failed"
    exit 1
fi

# Keep only last 5 backups
cd backups 2>/dev/null || exit
ls -t *.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm --
cd - >/dev/null 2>&1

echo "✅ Only the last 5 backups are kept."
log_action "Cleanup: Kept only last 5 backups"

echo "Backup completed and logged to $LOG_FILE"
