#!/usr/bin/env bash

set -uo pipefail

if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Run this restore script with sudo/root privileges." >&2
    exit 1
fi

if [[ $# -lt 2 ]]; then
    echo "Usage:"
    echo "  $0 BACKUP_FILE RESTORE_DIRECTORY"
    exit 1
fi

BACKUP_FILE="$1"
RESTORE_DIR="$2"
CHECKSUM_FILE="$BACKUP_FILE.sha256"

log() {
    printf '%s [RESTORE] %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S')" \
        "$*"
}

if [[ ! -f "$BACKUP_FILE" ]]; then
    echo "ERROR: Backup file not found: $BACKUP_FILE" >&2
    exit 1
fi

if [[ ! -f "$CHECKSUM_FILE" ]]; then
    echo "ERROR: Checksum file not found: $CHECKSUM_FILE" >&2
    exit 1
fi

BACKUP_DIR=$(dirname "$BACKUP_FILE")
BACKUP_NAME=$(basename "$BACKUP_FILE")

log "Verifying checksum."

if ! (
    cd "$BACKUP_DIR" &&
    sha256sum -c "$(basename "$CHECKSUM_FILE")"
); then
    echo "ERROR: Backup integrity verification failed." >&2
    exit 1
fi

log "Checksum passed."

log "Testing archive readability."

if ! tar -tzf "$BACKUP_FILE" >/dev/null; then
    echo "ERROR: Archive cannot be read." >&2
    exit 1
fi

log "Archive test passed."

mkdir -p "$RESTORE_DIR"

log "Restoring $BACKUP_NAME to $RESTORE_DIR"

if tar -xzf "$BACKUP_FILE" -C "$RESTORE_DIR"; then
    log "Restore completed."
else
    echo "ERROR: Restore failed." >&2
    exit 1
fi

log "Review restored files before replacing live data."

exit 0
