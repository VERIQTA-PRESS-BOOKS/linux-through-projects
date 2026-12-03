#!/usr/bin/env bash

set -u
set -o pipefail

PROJECT_DIR="$(
    cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." &&
    pwd
)"

CLI="$PROJECT_DIR/bin/sysadminctl"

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

expect_success() {

    local description="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        pass "$description"
    else
        fail "$description"
    fi
}

expect_failure() {

    local description="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        fail "$description"
    else
        pass "$description"
    fi
}

echo "============================================================"
echo " SYSADMINCTL CLI TESTS"
echo "============================================================"

if [[ -x "$CLI" ]]; then
    pass "CLI is executable"
else
    fail "CLI is not executable"
fi

expect_success \
    "help command" \
    "$CLI" help

expect_success \
    "version command" \
    "$CLI" version

expect_success \
    "info command" \
    "$CLI" info

expect_success \
    "uptime command" \
    "$CLI" uptime

expect_success \
    "cpu command" \
    "$CLI" cpu

expect_success \
    "memory command" \
    "$CLI" memory

expect_success \
    "storage command" \
    "$CLI" storage

expect_success \
    "processes command" \
    "$CLI" processes

expect_success \
    "processes --limit 5" \
    "$CLI" processes --limit 5

expect_failure \
    "reject nonnumeric process limit" \
    "$CLI" processes --limit abc

expect_failure \
    "reject zero process limit" \
    "$CLI" processes --limit 0

expect_success \
    "network command" \
    "$CLI" network

expect_success \
    "services command" \
    "$CLI" services

expect_success \
    "logs command" \
    "$CLI" logs

expect_failure \
    "reject invalid log count" \
    "$CLI" logs --lines abc

expect_failure \
    "reject unknown command" \
    "$CLI" definitely-not-a-command

echo
echo "============================================================"
echo " SUMMARY"
echo "============================================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
