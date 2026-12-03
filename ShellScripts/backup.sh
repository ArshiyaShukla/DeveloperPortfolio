
#!/bin/bash
# Author: Arshiya Shukla

# Check whether an argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the source folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and archive name
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

# Create compressed backup
if tar -czf "$ARCHIVE" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Filename: $FILENAME"
    echo "Size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."
    echo "$TIMESTAMP - FAILED - $FILENAME" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
