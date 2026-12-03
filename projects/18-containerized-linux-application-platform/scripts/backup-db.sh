#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_DIR="$(
    cd "$(dirname "${BASH_SOURCE[0]}")/.." \
    && pwd
)"

ENV_FILE="${PROJECT_DIR}/config/.env"
BACKUP_DIR="${PROJECT_DIR}/backups"

[[ -f "$ENV_FILE" ]] || {
    echo "Environment file missing."
    exit 1
}

DB_NAME="$(docker exec veriqta-db printenv MARIADB_DATABASE)"
[[ "$DB_NAME" =~ ^[A-Za-z0-9_]+$ ]] || {
    echo "Unexpected database name." >&2
    exit 1
}

umask 077
mkdir -p "$BACKUP_DIR"
chmod 0700 "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y%m%d-%H%M%S')"
TEMP_FILE="$(mktemp "${BACKUP_DIR}/.${DB_NAME}-${TIMESTAMP}.XXXXXX")"
FINAL_FILE="${BACKUP_DIR}/${DB_NAME}-${TIMESTAMP}.sql"
CHECKSUM_FILE="${FINAL_FILE}.sha256"

cleanup() {
    rm -f "$TEMP_FILE"
}

trap cleanup EXIT

echo "Creating database backup."

docker exec veriqta-db sh -c '
    export MYSQL_PWD="$MARIADB_ROOT_PASSWORD"
    exec mariadb-dump -u root --single-transaction --routines --triggers "$1"
' sh "$DB_NAME" > "$TEMP_FILE"

[[ -s "$TEMP_FILE" ]] || {
    echo "Backup file is empty."
    exit 1
}

chmod 0600 "$TEMP_FILE"

mv "$TEMP_FILE" "$FINAL_FILE"

sha256sum "$FINAL_FILE" \
    > "$CHECKSUM_FILE"

chmod 0600 \
    "$FINAL_FILE" \
    "$CHECKSUM_FILE"

trap - EXIT

echo "Backup created:"
echo "$FINAL_FILE"
echo
echo "Checksum:"
cat "$CHECKSUM_FILE"
