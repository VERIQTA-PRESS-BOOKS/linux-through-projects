#!/usr/bin/env bash

set -u
set -o pipefail

PROJECT_DIR="$(
    cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." &&
    pwd
)"

CLI="$PROJECT_DIR/bin/sysadminctl"

TMP_CONFIG="$(
    mktemp
)"

cleanup() {
    rm -f "$TMP_CONFIG"
}

trap cleanup EXIT

cat > "$TMP_CONFIG" <<'EOF'
CPU_LOAD_WARN_PERCENT=100000
CPU_LOAD_CRIT_PERCENT=200000

MEMORY_WARN_PERCENT=99
MEMORY_CRIT_PERCENT=100

DISK_WARN_PERCENT=99
DISK_CRIT_PERCENT=100

INODE_WARN_PERCENT=99
INODE_CRIT_PERCENT=100

CHECK_DNS=false
CHECK_GATEWAY=false
EOF

echo "Running health test with permissive thresholds..."

SYSADMINCTL_CONFIG="$TMP_CONFIG" \
"$CLI" health

status=$?

echo
echo "Health command exit status: $status"

case "$status" in
    0)
        echo "[PASS] The health command completed and reported healthy."
        ;;
    1|2)
        echo "[PASS] The health command completed. Review the warning or critical findings above."
        ;;
    *)
        echo "[FAIL] The health command did not complete with a documented health status." >&2
        exit 1
        ;;
esac
