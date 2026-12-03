#!/usr/bin/env bash

set -uo pipefail

PROJECT_DIR="${PROJECT_DIR:-$HOME/linux-backup-restore-system}"
CONFIG_FILE="$PROJECT_DIR/config/backup.conf"

if [[ ! -r "$CONFIG_FILE" ]]; then
    echo "ERROR: Cannot read configuration file: $CONFIG_FILE" >&2
    exit 1
fi

# shellcheck source=/dev/null
source "$CONFIG_FILE"

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
HOSTNAME_SHORT=$(hostname -s)

BACKUP_NAME="company-app_${HOSTNAME_SHORT}_${TIMESTAMP}.tar.gz"
BACKUP_FILE="$BACKUP_DIR/$BACKUP_NAME"
CHECKSUM_FILE="$BACKUP_FILE.sha256"

log() {
    local level="$1"
    shift
    local message="$*"

    printf '%s [%s] %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S')" \
        "$level" \
        "$message" | tee -a "$LOG_FILE"
}

fail() {
    log "ERROR" "$*"
    exit 1
}

if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Run this backup script with sudo/root privileges." >&2
    exit 1
fi

mkdir -p "$(dirname "$LOG_FILE")"

log "INFO" "Starting backup job."

[[ -d "$SOURCE_DIR" ]] ||
    fail "Source directory does not exist: $SOURCE_DIR"

[[ -r "$SOURCE_DIR" ]] ||
    fail "Source directory is not readable: $SOURCE_DIR"

mkdir -p "$BACKUP_DIR" ||
    fail "Unable to create backup directory: $BACKUP_DIR"

[[ -w "$BACKUP_DIR" ]] ||
    fail "Backup directory is not writable: $BACKUP_DIR"

SOURCE_PARENT=$(dirname "$SOURCE_DIR")
SOURCE_NAME=$(basename "$SOURCE_DIR")

log "INFO" "Source: $SOURCE_DIR"
log "INFO" "Destination: $BACKUP_FILE"

if tar -czf "$BACKUP_FILE" \
    -C "$SOURCE_PARENT" \
    "$SOURCE_NAME"; then
    log "INFO" "Archive creation completed."
else
    rm -f "$BACKUP_FILE"
    fail "Archive creation failed."
fi

if [[ ! -s "$BACKUP_FILE" ]]; then
    rm -f "$BACKUP_FILE"
    fail "Backup archive is missing or empty."
fi

if (
    cd "$BACKUP_DIR" &&
    sha256sum "$BACKUP_NAME" > "$BACKUP_NAME.sha256"
); then
    log "INFO" "Checksum created: $CHECKSUM_FILE"
else
    rm -f "$CHECKSUM_FILE"
    fail "Checksum creation failed."
fi

if (
    cd "$BACKUP_DIR" &&
    sha256sum -c "$BACKUP_NAME.sha256" >/dev/null
); then
    log "INFO" "Checksum verification passed."
else
    fail "Checksum verification failed."
fi

if tar -tzf "$BACKUP_FILE" >/dev/null; then
    log "INFO" "Archive readability test passed."
else
    fail "Archive readability test failed."
fi

log "INFO" "Applying retention policy: $RETENTION_DAYS days."

find "$BACKUP_DIR" \
    -maxdepth 1 \
    -type f \
    -name 'company-app_*.tar.gz' \
    -mtime "+$RETENTION_DAYS" \
    -print \
    -delete >> "$LOG_FILE" 2>&1

find "$BACKUP_DIR" \
    -maxdepth 1 \
    -type f \
    -name 'company-app_*.tar.gz.sha256' \
    -mtime "+$RETENTION_DAYS" \
    -print \
    -delete >> "$LOG_FILE" 2>&1

BACKUP_SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

log "INFO" "Backup size: $BACKUP_SIZE"
log "INFO" "Backup completed successfully."
log "INFO" "Backup file: $BACKUP_FILE"

exit 0
