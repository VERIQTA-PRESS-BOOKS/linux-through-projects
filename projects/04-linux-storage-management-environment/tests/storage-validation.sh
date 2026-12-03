#!/usr/bin/env bash

set -u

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

check_mount() {
    local mountpoint="$1"

    if findmnt -rn --mountpoint "$mountpoint" >/dev/null 2>&1; then
        pass "$mountpoint is mounted"
    else
        fail "$mountpoint is not mounted"
    fi
}

echo "=============================================="
echo " Linux Storage Management Validation"
echo "=============================================="

check_mount "/srv/app-data"
check_mount "/srv/archive"
check_mount "/srv/lvm-app"
check_mount "/srv/lvm-logs"

if findmnt --verify >/dev/null 2>&1; then
    pass "/etc/fstab validation passed"
else
    fail "/etc/fstab validation failed"
fi

if sudo -n pvs --noheadings -o vg_name 2>/dev/null |
    grep -Eq '^[[:space:]]*vg_app[[:space:]]*$'; then
    pass "LVM physical volume belongs to vg_app"
else
    fail "Expected LVM physical volume not found"
fi

if sudo -n vgs vg_app >/dev/null 2>&1; then
    pass "Volume group vg_app exists"
else
    fail "Volume group vg_app is missing"
fi

if sudo -n lvs vg_app/lv_app >/dev/null 2>&1; then
    pass "Logical volume lv_app exists"
else
    fail "Logical volume lv_app is missing"
fi

if sudo -n lvs vg_app/lv_logs >/dev/null 2>&1; then
    pass "Logical volume lv_logs exists"
else
    fail "Logical volume lv_logs is missing"
fi

APP_FS=$(findmnt -rn -o FSTYPE --mountpoint /srv/app-data 2>/dev/null || true)

if [[ "$APP_FS" == "ext4" ]]; then
    pass "/srv/app-data uses ext4"
else
    fail "/srv/app-data expected ext4, found: ${APP_FS:-none}"
fi

LVM_APP_FS=$(findmnt -rn -o FSTYPE --mountpoint /srv/lvm-app 2>/dev/null || true)

if [[ "$LVM_APP_FS" == "ext4" ]]; then
    pass "/srv/lvm-app uses ext4"
else
    fail "/srv/lvm-app expected ext4, found: ${LVM_APP_FS:-none}"
fi

if findmnt -rn --mountpoint /srv/app-data >/dev/null 2>&1 &&
    probe=$(mktemp /srv/app-data/.storage-write-test.XXXXXX 2>/dev/null); then
    if rm -- "$probe"; then
        pass "Current user can write to /srv/app-data"
    else
        fail "Could not remove the write-test file: $probe"
    fi
else
    fail "Current user cannot write to /srv/app-data"
fi

echo
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
