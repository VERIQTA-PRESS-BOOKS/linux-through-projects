#!/usr/bin/env bash

set -Eeuo pipefail

DATABASE="veriqta_portal"
BACKUP_DIR="/var/backups/veriqta-portal"
TIMESTAMP="$(date +'%Y%m%d-%H%M%S')"

if (( EUID != 0 )); then
    echo "Run this script with sudo." >&2
    exit 1
fi

install \
    -d \
    -o root \
    -g root \
    -m 0700 \
    "$BACKUP_DIR"

umask 077
STAGING_DIR="$(mktemp -d "$BACKUP_DIR/.pending.XXXXXXXX")"
trap 'rm -rf -- "$STAGING_DIR"' EXIT

BACKUP_NAME="${DATABASE}-${TIMESTAMP}-${STAGING_DIR##*.}.sql"
BACKUP_FILE="$BACKUP_DIR/$BACKUP_NAME"
CHECKSUM_FILE="${BACKUP_FILE}.sha256"

mariadb-dump \
    --single-transaction \
    --routines \
    --triggers \
    "$DATABASE" \
    > "$STAGING_DIR/$BACKUP_NAME"

test -s "$STAGING_DIR/$BACKUP_NAME"
(
    cd "$STAGING_DIR"
    sha256sum -- "$BACKUP_NAME" > "$BACKUP_NAME.sha256"
)

mv -- "$STAGING_DIR/$BACKUP_NAME.sha256" "$CHECKSUM_FILE"
mv -- "$STAGING_DIR/$BACKUP_NAME" "$BACKUP_FILE"

echo "Backup created:"
echo "$BACKUP_FILE"

echo
echo "Checksum:"
cat "$CHECKSUM_FILE"
