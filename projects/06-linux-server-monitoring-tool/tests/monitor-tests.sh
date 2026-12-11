#!/usr/bin/env bash

set -u

PROJECT_DIR="$HOME/linux-server-monitoring"

MONITOR="$PROJECT_DIR/scripts/server-monitor.sh"
CONFIG="$PROJECT_DIR/config/monitor.conf"
MONITOR_LOG="$PROJECT_DIR/logs/monitor.log"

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

echo "========================================"
echo " VERIQTA MONITORING TOOL TESTS"
echo "========================================"

if [[ -x "$MONITOR" ]]; then
    pass "Monitoring script exists and is executable"
else
    fail "Monitoring script missing or not executable"
fi

if [[ -r "$CONFIG" ]]; then
    pass "Configuration file is readable"
else
    fail "Configuration file is missing or unreadable"
fi

if command -v free >/dev/null; then
    pass "free command available"
else
    fail "free command unavailable"
fi

if command -v df >/dev/null; then
    pass "df command available"
else
    fail "df command unavailable"
fi

if command -v ps >/dev/null; then
    pass "ps command available"
else
    fail "ps command unavailable"
fi

if command -v systemctl >/dev/null; then
    pass "systemctl available"
else
    fail "systemctl unavailable"
fi

if [[ -r /proc/stat ]]; then
    pass "/proc/stat readable"
else
    fail "/proc/stat unavailable"
fi

if [[ -r /proc/loadavg ]]; then
    pass "/proc/loadavg readable"
else
    fail "/proc/loadavg unavailable"
fi

MEMORY_USAGE=$(free |
    awk '/^Mem:/ {
        if ($2 > 0)
            printf "%.0f", (($2-$7)/$2)*100
    }')

if [[ "$MEMORY_USAGE" =~ ^[0-9]+$ ]]; then
    pass "Memory metric parsed: ${MEMORY_USAGE}%"
else
    fail "Memory metric could not be parsed"
fi

ROOT_USAGE=$(df -P / |
    awk 'NR==2 {
        gsub("%","",$5)
        print $5
    }')

if [[ "$ROOT_USAGE" =~ ^[0-9]+$ ]]; then
    pass "Disk metric parsed: ${ROOT_USAGE}%"
else
    fail "Disk metric could not be parsed"
fi

LOAD=$(awk '{print $1}' /proc/loadavg)

if [[ "$LOAD" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    pass "Load average parsed: $LOAD"
else
    fail "Load average could not be parsed"
fi

if [[ -f "$MONITOR_LOG" ]]; then
    pass "Monitoring log exists"
else
    echo "[INFO] Monitoring log not created yet"
fi

echo
echo "========================================"
echo " RESULTS"
echo "========================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
