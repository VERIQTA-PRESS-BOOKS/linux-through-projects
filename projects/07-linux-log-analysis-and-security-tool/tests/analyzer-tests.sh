#!/usr/bin/env bash

set -u

PROJECT_DIR="$HOME/linux-log-security-tool"

ANALYZER="$PROJECT_DIR/scripts/log-security-analyzer.sh"
CONFIG="$PROJECT_DIR/config/analyzer.conf"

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

echo "================================================"
echo " VERIQTA LOG ANALYZER TESTS"
echo "================================================"
echo

if [[ -x "$ANALYZER" ]]; then
    pass "Analyzer exists and is executable"
else
    fail "Analyzer missing or not executable"
fi

if [[ -r "$CONFIG" ]]; then
    pass "Configuration exists and is readable"
else
    fail "Configuration missing or unreadable"
fi

for command in journalctl grep awk sed sort uniq systemctl logger flock; do

    if command -v "$command" >/dev/null 2>&1; then
        pass "$command available"
    else
        fail "$command unavailable"
    fi

done

if systemctl is-active --quiet systemd-journald; then
    pass "systemd-journald active"
else
    fail "systemd-journald not active"
fi

TEST_MARKER="VERIQTA_PROJECT07_TEST_$$"

logger "$TEST_MARKER"

sleep 1

if journalctl \
    --since "2 minutes ago" \
    --no-pager 2>/dev/null |
    grep -q "$TEST_MARKER"; then

    pass "Test journal event discovered"
else
    fail "Test journal event not discovered"
fi

ERROR_COUNT="$(
    journalctl \
        -p err \
        --since "5 minutes ago" \
        --no-pager 2>/dev/null |
    awk 'NF {count++} END {print count+0}'
)"

if [[ "$ERROR_COUNT" =~ ^[0-9]+$ ]]; then
    pass "Error count parsed: $ERROR_COUNT"
else
    fail "Error count could not be parsed"
fi

FAILED_COUNT="$(
    systemctl \
        --failed \
        --no-legend \
        --plain 2>/dev/null |
    awk 'NF {count++} END {print count+0}'
)"

if [[ "$FAILED_COUNT" =~ ^[0-9]+$ ]]; then
    pass "Failed-unit count parsed: $FAILED_COUNT"
else
    fail "Failed-unit count could not be parsed"
fi

echo
echo "================================================"
echo " RESULTS"
echo "================================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
