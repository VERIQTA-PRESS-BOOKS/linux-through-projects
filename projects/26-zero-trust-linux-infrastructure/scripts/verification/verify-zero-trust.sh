#!/usr/bin/env bash
set -u

PASS=0
FAIL=0

pass() {
    printf '[PASS] %s\n' "$1"
    PASS=$((PASS + 1))
}

fail() {
    printf '[FAIL] %s\n' "$1"
    FAIL=$((FAIL + 1))
}

expect_open() {
    local host="$1"
    local port="$2"
    local name="$3"

    if nc -z -w 3 "$host" "$port" >/dev/null 2>&1; then
        pass "$name"
    else
        fail "$name"
    fi
}

expect_closed() {
    local host="$1"
    local port="$2"
    local name="$3"

    if nc -z -w 3 "$host" "$port" >/dev/null 2>&1; then
        fail "$name"
    else
        pass "$name"
    fi
}

echo "VERIQTA Zero-Trust Verification"
echo "UTC: $(date -u +"%Y-%m-%dT%H:%M:%SZ")"
echo

expect_open \
    10.99.0.1 \
    22 \
    "Gateway SSH reachable through VPN"

expect_closed \
    10.30.30.11 \
    22 \
    "DB SSH not directly reachable from ADMIN01"

echo
echo "Passed: ${PASS}"
echo "Failed: ${FAIL}"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
