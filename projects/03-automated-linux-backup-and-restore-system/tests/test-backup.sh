#!/usr/bin/env bash

set -u

BACKUP_DIR="/var/backups/company-app"
SOURCE_DIR="/srv/company-app"

PASS=0
FAIL=0

pass() {
    echo "[PASS] $1"
    PASS=$((PASS + 1))
}

fail() {
    echo "[FAIL] $1"
    FAIL=$((FAIL + 1))
}

echo "=========================================="
echo " Backup & Restore Validation"
echo "=========================================="

if [[ -d "$SOURCE_DIR" ]]; then
    pass "Source directory exists"
else
    fail "Source directory is missing"
fi

if [[ -d "$BACKUP_DIR" ]]; then
    pass "Backup directory exists"
else
    fail "Backup directory is missing"
fi

LATEST_BACKUP=$(
    find "$BACKUP_DIR" \
        -maxdepth 1 \
        -type f \
        -name 'company-app_*.tar.gz' \
        -printf '%T@ %p\n' 2>/dev/null |
    sort -nr |
    head -n 1 |
    cut -d' ' -f2-
)

if [[ -n "${LATEST_BACKUP:-}" && -f "$LATEST_BACKUP" ]]; then
    pass "At least one backup archive exists"
else
    fail "No generated backup archive found"

    echo
    echo "Passed: $PASS"
    echo "Failed: $FAIL"
    exit 1
fi

CHECKSUM_FILE="$LATEST_BACKUP.sha256"

if [[ -f "$CHECKSUM_FILE" ]]; then
    pass "Checksum file exists"
else
    fail "Checksum file is missing"
fi

if (
    cd "$BACKUP_DIR" &&
    sha256sum -c "$(basename "$CHECKSUM_FILE")" >/dev/null 2>&1
); then
    pass "Backup checksum passes"
else
    fail "Backup checksum failed"
fi

if tar -tzf "$LATEST_BACKUP" >/dev/null 2>&1; then
    pass "Backup archive is readable"
else
    fail "Backup archive is unreadable"
fi

if tar -tzf "$LATEST_BACKUP" |
    grep -q '^company-app/data/customers.csv$'; then
    pass "Critical customers.csv exists inside backup"
else
    fail "Critical customers.csv is missing from backup"
fi

MODE=$(stat -c '%a' "$BACKUP_DIR")

if [[ "$MODE" == "700" ]]; then
    pass "Backup directory mode is 700"
else
    fail "Backup directory mode is $MODE, expected 700"
fi

echo
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
