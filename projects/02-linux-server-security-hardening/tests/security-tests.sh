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

check_equals() {
    local actual="$1"
    local expected="$2"
    local description="$3"

    if [[ "$actual" == "$expected" ]]; then
        pass "$description"
    else
        fail "$description (expected: $expected, actual: $actual)"
    fi
}

echo "=========================================="
echo " Linux Security Hardening Test Suite"
echo "=========================================="

if sshd -t 2>/dev/null; then
    pass "SSH configuration syntax is valid"
else
    fail "SSH configuration syntax is invalid"
fi

ROOT_LOGIN=$(sshd -T 2>/dev/null |
    awk '$1=="permitrootlogin" {print $2}')

check_equals "$ROOT_LOGIN" "no" \
    "Direct root SSH login is disabled"

PUBKEY=$(sshd -T 2>/dev/null |
    awk '$1=="pubkeyauthentication" {print $2}')

check_equals "$PUBKEY" "yes" \
    "SSH public-key authentication is enabled"

PASSWORD_AUTH=$(sshd -T 2>/dev/null |
    awk '$1=="passwordauthentication" {print $2}')

case "${1:-}" in
    --key-only)
        check_equals "$PASSWORD_AUTH" "no" \
            "SSH password authentication is disabled"
        KBD_AUTH=$(sshd -T 2>/dev/null |
            awk '$1=="kbdinteractiveauthentication" {print $2}')
        check_equals "$KBD_AUTH" "no" \
            "SSH keyboard-interactive authentication is disabled"
        ;;
    "")
        echo "[INFO] Key-only policy not asserted"
        ;;
    *)
        printf 'Usage: %s [--key-only]\n' "$0" >&2
        exit 2
        ;;
esac

MAX_AUTH_TRIES=$(sshd -T 2>/dev/null |
    awk '$1=="maxauthtries" {print $2}')
check_equals "$MAX_AUTH_TRIES" "3" \
    "Authentication attempts per connection are limited"

if ufw status 2>/dev/null | grep -q '^Status: active'; then
    pass "UFW is active"
else
    fail "UFW is not active"
fi

if ufw status verbose 2>/dev/null |
    grep -qi 'deny (incoming)'; then
    pass "Default incoming firewall policy is deny"
else
    fail "Default incoming firewall policy is not deny"
fi

if systemctl is-active --quiet ssh.service ||
    systemctl is-active --quiet ssh.socket; then
    pass "SSH service or socket is active"
else
    fail "Neither SSH service nor socket is active"
fi

UID0_COUNT=$(awk -F: '$3 == 0 {count++} END {print count+0}' \
    /etc/passwd)

if [[ "$UID0_COUNT" -eq 1 ]]; then
    pass "Only one UID 0 account exists"
else
    fail "Unexpected number of UID 0 accounts: $UID0_COUNT"
fi

TMP_MODE=$(stat -c '%a' /tmp)

if [[ "$TMP_MODE" == "1777" ]]; then
    pass "/tmp has expected sticky-bit permissions"
else
    fail "/tmp mode requires review: $TMP_MODE"
fi

echo
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
