#!/usr/bin/env bash

set -u
set -o pipefail

DNS_SERVER="192.168.50.10"
ZONE="lab.veriqta.test"

PASS=0
FAIL=0

pass() {
    printf 'PASS: %s\n' "$1"
    PASS=$((PASS + 1))
}

fail() {
    printf 'FAIL: %s\n' "$1"
    FAIL=$((FAIL + 1))
}

check_command() {
    if command -v "$1" >/dev/null 2>&1; then
        pass "command available: $1"
    else
        fail "command missing: $1"
    fi
}

check_service() {
    local service="$1"

    if systemctl is-active --quiet "$service"; then
        pass "service active: $service"
    else
        fail "service inactive: $service"
    fi
}

check_dns_a() {
    local name="$1"
    local expected="$2"
    local actual

    actual="$(
        dig +time=2 +tries=1 +short @"$DNS_SERVER" "$name" A \
        | tail -n 1
    )"

    if [[ "$actual" == "$expected" ]]; then
        pass "$name -> $expected"
    else
        fail "$name expected $expected, got ${actual:-NO_ANSWER}"
    fi
}

check_dns_ptr() {
    local address="$1"
    local expected="$2"
    local actual

    actual="$(
        dig +time=2 +tries=1 +short @"$DNS_SERVER" -x "$address" \
        | tail -n 1
    )"

    if [[ "$actual" == "$expected" ]]; then
        pass "$address -> $expected"
    else
        fail "$address expected $expected, got ${actual:-NO_ANSWER}"
    fi
}

check_command dig
check_command ip
check_command ss
check_command systemctl

check_service "${BIND_UNIT:-bind9}"
check_service "${KEA_UNIT:-kea-dhcp4-server}"

check_dns_a \
    "ns01.${ZONE}" \
    "192.168.50.10"

check_dns_a \
    "web01.${ZONE}" \
    "192.168.50.20"

check_dns_a \
    "db01.${ZONE}" \
    "192.168.50.30"

check_dns_ptr \
    "192.168.50.10" \
    "ns01.${ZONE}."

check_dns_ptr \
    "192.168.50.20" \
    "web01.${ZONE}."

check_dns_ptr \
    "192.168.50.30" \
    "db01.${ZONE}."

if [[ -n "$(ss -H -lun "src $DNS_SERVER and sport = :53")" ]]; then
    pass "UDP/53 listener on $DNS_SERVER"
else
    fail "UDP/53 listener missing on $DNS_SERVER"
fi

if [[ -n "$(ss -H -ltn "src $DNS_SERVER and sport = :53")" ]]; then
    pass "TCP/53 listener on $DNS_SERVER"
else
    fail "TCP/53 listener missing on $DNS_SERVER"
fi

printf '\nSummary: %d passed, %d failed\n' \
    "$PASS" "$FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
