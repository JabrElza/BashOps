#!/bin/bash
# backup.sh - backs up a folder and deletes backups older than 3 days

SOURCE="$1"
TARGET="${2:-$HOME/backups}"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# make a compressed backup with the date in the name
backup() {
    tar -czf "$TARGET/backup_$DATE.tar.gz" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"
    echo "Backup created: $TARGET/backup_$DATE.tar.gz"
}

# delete backups older than 3 days
cleanup() {
    for file in $(find "$TARGET" -name "backup_*.tar.gz" -mtime +3); do
        rm "$file"
        echo "Deleted old backup: $file"
    done
}

# stop if the folder does not exist
if [ ! -d "$SOURCE" ]; then
    echo "Usage: ./backup.sh <folder> [target_folder]"
    exit 1
fi

mkdir -p "$TARGET"
backup
cleanup
