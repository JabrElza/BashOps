#!/bin/bash
# backup.sh - Backs up a directory into a timestamped .tar.gz file
#             and deletes backups older than 3 days.
#
# Usage:   ./backup.sh <source_directory> [target_directory]
# Example: ./backup.sh ~/Documents ~/backups

# ---------- Settings ----------
SOURCE_DIR="$1"                       # directory to back up (required)
TARGET_DIR="${2:-$HOME/backups}"      # where backups are stored (default: ~/backups)
RETENTION_DAYS=3                      # delete backups older than this many days
LOG_FILE="$TARGET_DIR/backup.log"     # log of every run
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)  # e.g. 2026-11-02_14-30-00

# ---------- Functions ----------

# Write a message to the screen and to the log file
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Make sure the user gave a valid source directory and the target exists
check_inputs() {
    if [ -z "$SOURCE_DIR" ]; then
        echo "Usage: $0 <source_directory> [target_directory]"
        exit 1
    fi

    if [ ! -d "$SOURCE_DIR" ]; then
        echo "ERROR: Source directory '$SOURCE_DIR' does not exist."
        exit 1
    fi

    mkdir -p "$TARGET_DIR" || { echo "ERROR: Cannot create '$TARGET_DIR'."; exit 1; }
}

# Create the compressed, timestamped backup
create_backup() {
    local name
    name=$(basename "$(realpath "$SOURCE_DIR")")
    BACKUP_FILE="$TARGET_DIR/${name}_backup_${TIMESTAMP}.tar.gz"

    if tar -czf "$BACKUP_FILE" -C "$(dirname "$(realpath "$SOURCE_DIR")")" "$name"; then
        local size
        size=$(du -h "$BACKUP_FILE" | cut -f1)
        log_message "SUCCESS: Created $BACKUP_FILE ($size)"
    else
        log_message "ERROR: Backup of $SOURCE_DIR failed."
        exit 1
    fi
}

# Delete backups older than RETENTION_DAYS (loops over each old file)
delete_old_backups() {
    local count=0
    for old_file in $(find "$TARGET_DIR" -maxdepth 1 -name "*_backup_*.tar.gz" -mtime +"$RETENTION_DAYS"); do
        rm -f "$old_file"
        log_message "DELETED old backup: $old_file"
        count=$((count + 1))
    done
    log_message "Cleanup done. $count old backup(s) removed."
}

# List the backups that remain
list_backups() {
    log_message "Current backups in $TARGET_DIR:"
    for f in "$TARGET_DIR"/*_backup_*.tar.gz; do
        [ -e "$f" ] && echo "  $(basename "$f")"
    done
}

# ---------- Main ----------
check_inputs
create_backup
delete_old_backups
list_backups
