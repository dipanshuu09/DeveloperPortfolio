#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <source_directory>"
    exit 1
fi

SOURCE_DIR="$1"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup filename
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

# Check backup result
if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_FILE"
    echo "Backup size: $SIZE"
    echo "[$(date)] SUCCESS: $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed!"
    echo "[$(date)] FAILED: $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
