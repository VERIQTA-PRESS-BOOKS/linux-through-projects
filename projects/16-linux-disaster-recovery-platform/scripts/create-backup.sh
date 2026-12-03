#!/usr/bin/env bash

set -Eeuo pipefail
umask 077

PROJECT_ROOT="/opt/veriqta-dr"
STAGING_ROOT="${PROJECT_ROOT}/staging"
LOG_DIR="${PROJECT_ROOT}/logs"

REMOTE_HOST="backup01"
REMOTE_ROOT="/srv/backups/prod01"

DATABASE="veriqta_portal"

LOCK_FILE="/run/lock/veriqta-dr-backup.lock"

timestamp="$(date -u '+%Y%m%dT%H%M%SZ')"
backup_name="backup-${timestamp}"
workdir="${STAGING_ROOT}/${backup_name}"
logfile="${LOG_DIR}/backup-${timestamp}.log"

mkdir -p "$STAGING_ROOT" "$LOG_DIR"

exec 9>"$LOCK_FILE"

if ! flock -n 9; then
    echo "Another backup process is already running."
    exit 1
fi

cleanup_on_error() {
    rc=$?

    if (( rc != 0 )); then
        echo "Backup failed with exit code ${rc}" >> "$logfile"
        rm -rf "$workdir"
    fi

    exit "$rc"
}

mkdir -- "$workdir"
trap cleanup_on_error EXIT

log() {
    printf '%s %s\n' \
        "$(date --iso-8601=seconds)" \
        "$*" | tee -a "$logfile"
}

log "Starting backup ${backup_name}"

mkdir -p "$workdir/metadata"

log "Recording system metadata"

hostnamectl > "$workdir/metadata/hostnamectl.txt"
cp /etc/os-release "$workdir/metadata/os-release.txt"
uname -a > "$workdir/metadata/kernel.txt"
dpkg-query -W > "$workdir/metadata/packages.txt"

systemctl list-unit-files \
    > "$workdir/metadata/unit-files.txt"

systemctl list-units --type=service \
    > "$workdir/metadata/services.txt"

ss -lntup \
    > "$workdir/metadata/listeners.txt"

ufw status verbose \
    > "$workdir/metadata/firewall.txt" 2>&1 || true

stat \
    /srv/veriqta-portal \
    /srv/veriqta-portal/public \
    /etc/veriqta-portal \
    > "$workdir/metadata/permissions.txt"

log "Backing up application files"

tar \
    --numeric-owner \
    -czpf "$workdir/application.tar.gz" \
    /srv/veriqta-portal

log "Backing up configuration"

tar \
    --numeric-owner \
    -czpf "$workdir/configuration.tar.gz" \
    /etc/veriqta-portal \
    /etc/nginx/sites-available/veriqta-portal.conf

log "Creating database dump"

mariadb-dump \
    --single-transaction \
    --routines \
    --triggers \
    --databases "$DATABASE" \
    > "$workdir/database.sql"

test -s "$workdir/database.sql"

log "Creating manifest"

{
    echo "VERIQTA Linux Disaster Recovery Backup"
    echo "Backup ID: ${backup_name}"
    echo "Source host: $(hostname)"
    echo "Created UTC: $(date -u --iso-8601=seconds)"
    echo "Database: ${DATABASE}"
    echo
    echo "Contents:"
    find "$workdir" -maxdepth 2 -type f -printf '%P\n' | sort
} > "$workdir/MANIFEST.txt"

log "Generating checksums"

(
    cd "$workdir"
    find . -type f \
        ! -path './SHA256SUMS' \
        -print0 \
        | LC_ALL=C sort -z \
        | xargs -0 sha256sum \
        > SHA256SUMS
)

log "Verifying checksums before transfer"

(
    cd "$workdir"
    sha256sum --check SHA256SUMS
)

incoming="${REMOTE_ROOT}/.incoming-${backup_name}"
remote_set="${REMOTE_ROOT}/${backup_name}"

log "Reserving an unpublished backup directory on ${REMOTE_HOST}"

ssh "$REMOTE_HOST" \
    "test ! -e '${remote_set}' && mkdir -m 0700 -- '${incoming}'"

log "Transferring backup to ${REMOTE_HOST}"

rsync \
    -a \
    --protect-args \
    "$workdir/" \
    "${REMOTE_HOST}:${incoming}/"

log "Verifying the remote copy and publishing the recovery point"

ssh "$REMOTE_HOST" \
    "cd '${incoming}' && sha256sum --strict --check SHA256SUMS &&
     test ! -e '${remote_set}' && mv -T -- '${incoming}' '${remote_set}'"

log "Backup completed successfully: ${backup_name}"
