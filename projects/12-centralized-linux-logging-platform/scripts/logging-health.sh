#!/usr/bin/env bash

set -u
set -o pipefail

LOG_ROOT="/var/log/remote"

EXPECTED_HOSTS=(
    "web01"
    "app01"
    "db01"
)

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

if systemctl is-active --quiet rsyslog; then
    pass "Collector rsyslog is active"
else
    fail "Collector rsyslog is not active"
fi

if sudo rsyslogd -N1 >/dev/null 2>&1; then
    pass "Collector configuration validates"
else
    fail "Collector configuration is invalid"
fi

if ss -lnt | awk '$4 ~ /:514$/ {found=1} END {exit !found}'; then
    pass "TCP 514 is listening"
else
    fail "TCP 514 is not listening"
fi

if [[ -d "$LOG_ROOT" ]]; then
    pass "Remote log root exists"
else
    fail "Remote log root does not exist"
fi

for host in "${EXPECTED_HOSTS[@]}"; do

    if [[ -f "$LOG_ROOT/$host/syslog.log" ]]; then
        pass "$host centralized log exists"
    else
        fail "$host centralized log is missing"
    fi

done

ROOT_USE="$(
    df \
        --output=pcent \
        /var/log \
    | tail -n 1 \
    | tr -dc '0-9'
)"

if [[ -n "$ROOT_USE" ]] && (( ROOT_USE < 80 )); then
    pass "/var/log filesystem usage is ${ROOT_USE}%"
else
    fail "/var/log filesystem usage is ${ROOT_USE:-unknown}%"
fi

echo
printf 'Passed: %d\n' "$PASS"
printf 'Failed: %d\n' "$FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
