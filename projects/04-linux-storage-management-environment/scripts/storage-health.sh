#!/usr/bin/env bash

set -u

WARNING_THRESHOLD=80
CRITICAL_THRESHOLD=90

section() {
    echo
    echo "=================================================="
    echo "$1"
    echo "=================================================="
}

section "LINUX STORAGE HEALTH REPORT"

echo "Date: $(date)"
echo "Hostname: $(hostname)"

section "BLOCK DEVICES"

lsblk -o NAME,SIZE,TYPE,FSTYPE,FSVER,LABEL,MOUNTPOINTS

section "FILESYSTEM CAPACITY"

df -hT

section "INODE CAPACITY"

df -i

section "PROJECT MOUNTS"

for mountpoint in \
    /srv/app-data \
    /srv/archive \
    /srv/lvm-app \
    /srv/lvm-logs
do
    if findmnt -rn "$mountpoint" >/dev/null 2>&1; then
        echo "[OK] $mountpoint is mounted"
    else
        echo "[FAIL] $mountpoint is not mounted"
    fi
done

section "FILESYSTEM USAGE ALERTS"

df -P -x tmpfs -x devtmpfs |
awk -v warn="$WARNING_THRESHOLD" -v crit="$CRITICAL_THRESHOLD" '
NR > 1 {
    usage=$5
    gsub("%","",usage)

    if (usage >= crit)
        printf "[CRITICAL] %s is %s%% full\n", $6, usage
    else if (usage >= warn)
        printf "[WARNING] %s is %s%% full\n", $6, usage
    else
        printf "[OK] %s is %s%% full\n", $6, usage
}'

section "LVM PHYSICAL VOLUMES"

if command -v pvs >/dev/null 2>&1; then
    pvs
else
    echo "LVM tools not installed."
fi

section "LVM VOLUME GROUPS"

if command -v vgs >/dev/null 2>&1; then
    vgs
fi

section "LVM LOGICAL VOLUMES"

if command -v lvs >/dev/null 2>&1; then
    lvs
fi

section "PROJECT DIRECTORY USAGE"

for path in \
    /srv/app-data \
    /srv/archive \
    /srv/lvm-app \
    /srv/lvm-logs
do
    if [[ -d "$path" ]]; then
        du -sh "$path" 2>/dev/null || true
    fi
done

section "FSTAB VALIDATION"

findmnt --verify --verbose || true

section "REPORT COMPLETE"
