#!/usr/bin/env bash

set -u
set -o pipefail

SERVICES=(
    "nginx"
    "veriqta-api"
    "veriqta-worker"
    "veriqta-heartbeat"
)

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

echo "============================================================"
echo " VERIQTA SERVICE RELIABILITY TESTS"
echo "============================================================"
echo

for service in "${SERVICES[@]}"; do

    if systemctl is-active --quiet "$service"; then
        pass "$service active"
    else
        fail "$service inactive or failed"
    fi

    if systemctl is-enabled --quiet "$service"; then
        pass "$service enabled"
    else
        fail "$service not enabled"
    fi

done

if curl \
    --fail \
    --silent \
    --max-time 5 \
    http://127.0.0.1:8080/health \
    >/dev/null; then

    pass "API health endpoint"
else
    fail "API health endpoint"
fi

if ss -lnt |
grep -q '127\.0\.0\.1:8080'; then
    pass "API listening on loopback port 8080"
else
    fail "API not detected on expected listener"
fi

if curl \
    --fail \
    --silent \
    --max-time 5 \
    http://127.0.0.1/ \
    >/dev/null; then

    pass "Nginx HTTP response"
else
    fail "Nginx HTTP response"
fi

if sudo test -f /var/lib/veriqta-heartbeat/heartbeat.txt; then
    pass "Heartbeat file exists"
else
    fail "Heartbeat file missing or could not be inspected"
fi

for unit_file in \
    /etc/systemd/system/veriqta-api.service \
    /etc/systemd/system/veriqta-worker.service \
    /etc/systemd/system/veriqta-heartbeat.service
do

    if sudo systemd-analyze verify "$unit_file" \
        >/dev/null 2>&1; then

        pass "$(basename "$unit_file") verifies"
    else
        fail "$(basename "$unit_file") verification failed"
    fi

done

echo
echo "============================================================"
echo " TEST SUMMARY"
echo "============================================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
