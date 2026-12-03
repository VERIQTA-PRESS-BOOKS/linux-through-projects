#!/usr/bin/env bash

set -Eeuo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 BACKUP_DIRECTORY" >&2
    exit 64
fi

BACKUP_DIR="$1"

required=(
    "application.tar.gz"
    "configuration.tar.gz"
    "database.sql"
    "MANIFEST.txt"
    "SHA256SUMS"
)

failures=0

if [[ ! -d "$BACKUP_DIR" ]]; then
    echo "FAIL: backup directory not found: $BACKUP_DIR"
    exit 1
fi

for item in "${required[@]}"; do
    if [[ ! -s "${BACKUP_DIR}/${item}" ]]; then
        echo "FAIL: missing or empty ${item}"
        ((failures+=1))
    else
        echo "PASS: ${item}"
    fi
done

if [[ ! -d "${BACKUP_DIR}/metadata" ]]; then
    echo "FAIL: metadata directory missing"
    ((failures+=1))
else
    echo "PASS: metadata directory"
fi

if (( failures == 0 )); then
    echo "Checking SHA-256 integrity and manifest coverage"

    (
        cd "$BACKUP_DIR" || exit 1
        if [[ -n "$(find . ! -type f ! -type d -print -quit)" ]]; then
            echo "FAIL: unexpected filesystem entry in backup"
            exit 1
        fi
        find . -type f ! -path './SHA256SUMS' -print0 \
            | LC_ALL=C sort -z \
            | xargs -0 sha256sum \
            | cmp - SHA256SUMS
    ) || failures=$((failures + 1))
fi

if (( failures > 0 )); then
    echo "BACKUP VALIDATION FAILED"
    exit 1
fi

echo "BACKUP VALIDATION PASSED"
