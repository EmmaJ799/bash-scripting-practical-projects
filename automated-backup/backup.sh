
#!/bin/bash

# Automated Backup Script
# Purpose: Back up a directory into a compressed archive.

SOURCE="$HOME/backup-source"
DESTINATION="$HOME/backups"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_$TIMESTAMP.tar.gz"

echo "================================"
echo "      AUTOMATED BACKUP"
echo "================================"

# Check if the source directory exists
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist."
    exit 1
fi

# Create the backup destination
mkdir -p "$DESTINATION"

# Create the compressed backup
tar -czf "$DESTINATION/$BACKUP_FILE" -C "$SOURCE" .

# Check if the backup succeeded
if [ $? -eq 0 ]; then
    echo "Backup completed successfully."
    echo "Backup location: $DESTINATION/$BACKUP_FILE"
else
    echo "ERROR: Backup failed."
    exit 1
fi

echo "Backup process finished."
