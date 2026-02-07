#!/bin/bash

# Configuration
BACKUP_DIR="$HOME/backups"
mkdir -p "$BACKUP_DIR"

# UI Menu
echo "=================================="
echo " Automated Backup and Recovery "
echo "=================================="
echo "1. Take Backup"
echo "2. Restore Backup"
echo "3. Exit"

read -p "Choose an option (1-3): " choice

case $choice in
  1)
    read -p "Enter directory to backup: " SRC_DIR
    if [ ! -d "$SRC_DIR" ]; then
      echo "Error: Directory does not exist!"
      exit 1
    fi
    DATE=$(date +"%Y-%m-%d_%H-%M-%S")
    BACKUP_FILE="$BACKUP_DIR/backup_$(basename $SRC_DIR)_$DATE.tar.gz"
    
    # Compression command
    tar -czf "$BACKUP_FILE" "$SRC_DIR"
    echo "Backup created successfully: $BACKUP_FILE"
    ;;

  2)
    read -p "Enter backup file path (.tar.gz): " BACKUP_FILE
    read -p "Enter restore destination: " DEST_DIR
    if [ ! -f "$BACKUP_FILE" ]; then
      echo "Error: Backup file not found!"
      exit 1
    fi
    mkdir -p "$DEST_DIR"
    tar -xzf "$BACKUP_FILE" -C "$DEST_DIR"
    echo "Backup restored successfully to $DEST_DIR."
    ;;

  3)
    echo "Exiting..."
    exit 0
    ;;

  *)
    echo "Invalid choice!"
    ;;
esac
