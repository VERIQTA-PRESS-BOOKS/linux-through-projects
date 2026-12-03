#!/usr/bin/env bash

set -eu

SOURCE_DIR="/srv/company-app"
BACKUP_DIR="/var/backups/company-app"

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/starter-company-app_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

echo "Backup created: $BACKUP_FILE"
