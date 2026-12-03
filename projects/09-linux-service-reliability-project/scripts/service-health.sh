#!/usr/bin/env bash

set -u
set -o pipefail

SERVICES=(
    "nginx"
    "veriqta-api"
    "veriqta-worker"
    "veriqta-heartbeat"
)

API_URL="http://127.0.0.1:8080/health"
HEARTBEAT_FILE="/var/lib/veriqta-heartbeat/heartbeat.txt"
HEARTBEAT_MAX_AGE=30

PASS=0
WARN=0
FAIL=0

pass() {
    echo "[PASS] $1"
    PASS=$((PASS + 1))
}

warn() {
    echo "[WARN] $1"
    WARN=$((WARN + 1))
}

fail() {
    echo "[FAIL] $1"
    FAIL=$((FAIL + 1))
}

echo "============================================================"
echo " VERIQTA SERVICE HEALTH REPORT"
echo "============================================================"
echo
echo "Timestamp: $(date --iso-8601=seconds)"
echo "Hostname:  $(hostname)"
echo

for service in "${SERVICES[@]}"; do

    echo "------------------------------------------------------------"
    echo "Service: $service"

    if systemctl is-active --quiet "$service"; then
        pass "$service is active"
    else
        fail "$service is not active"
    fi

    if systemctl is-enabled --quiet "$service"; then
        pass "$service is enabled"
    else
        warn "$service is not enabled"
    fi

    main_pid="$(
        systemctl show "$service" \
        -p MainPID \
        --value \
        2>/dev/null
    )"

    echo "Main PID: ${main_pid:-unknown}"

    restarts="$(
        systemctl show "$service" \
        -p NRestarts \
        --value \
        2>/dev/null
    )"

    echo "Restart count: ${restarts:-unknown}"
    echo

done

echo "------------------------------------------------------------"
echo "API Functional Check"

if curl \
    --fail \
    --silent \
    --show-error \
    --max-time 5 \
    "$API_URL" \
    >/dev/null; then

    pass "veriqta-api health endpoint responded successfully"
else
    fail "veriqta-api health endpoint failed"
fi

echo
echo "------------------------------------------------------------"
echo "Heartbeat Freshness Check"

if sudo test -f "$HEARTBEAT_FILE" &&
    heartbeat_mtime="$(sudo stat -c %Y "$HEARTBEAT_FILE")"; then

    current_time="$(date +%s)"
    heartbeat_age=$((current_time - heartbeat_mtime))

    echo "Heartbeat age: ${heartbeat_age}s"

    if (( heartbeat_age >= 0 && heartbeat_age <= HEARTBEAT_MAX_AGE )); then
        pass "Heartbeat is fresh"
    else
        fail "Heartbeat is stale or has a future timestamp"
    fi

else
    fail "Heartbeat file is missing or could not be inspected"
fi

echo
echo "------------------------------------------------------------"
echo "Failed systemd units"

failed_units="$(
    systemctl --failed \
    --no-legend \
    --plain
)"

if [[ -z "$failed_units" ]]; then
    pass "No failed systemd units detected"
else
    warn "Failed systemd units exist"
    printf '%s\n' "$failed_units"
fi

echo
echo "============================================================"
echo " SUMMARY"
echo "============================================================"
echo "PASS: $PASS"
echo "WARN: $WARN"
echo "FAIL: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
