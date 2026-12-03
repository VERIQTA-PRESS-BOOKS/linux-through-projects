#!/usr/bin/env bash

set -u

VIP="192.168.56.100"
LB1="192.168.56.20"
LB2="192.168.56.21"
WEB1="192.168.56.31"
WEB2="192.168.56.32"

pass() {
    printf 'PASS: %s\n' "$1"
}

warn() {
    printf 'WARN: %s\n' "$1"
}

fail() {
    printf 'FAIL: %s\n' "$1"
}

echo "============================================"
echo " VERIQTA HA CLUSTER HEALTH"
echo " $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
echo "============================================"

echo
echo "[NODE REACHABILITY]"

for node in "$LB1" "$LB2" "$WEB1" "$WEB2"; do
    if ping -c 1 -W 1 "$node" > /dev/null 2>&1; then
        pass "$node reachable"
    else
        warn "$node does not answer ICMP"
    fi
done

echo
echo "[BACKEND HEALTH]"

healthy_backends=0

if curl -fsS --max-time 2 \
    "http://${WEB1}/health" > /dev/null; then
    pass "WEB01 application health"
    ((healthy_backends+=1))
else
    warn "WEB01 application health failed"
fi

if curl -fsS --max-time 2 \
    "http://${WEB2}/health" > /dev/null; then
    pass "WEB02 application health"
    ((healthy_backends+=1))
else
    warn "WEB02 application health failed"
fi

echo
echo "[VIP SERVICE]"

vip_ok=0
if response="$(curl -fsS --max-time 3 "http://${VIP}/")"; then
    if grep -q 'WEB01' <<< "$response"; then
        pass "VIP returned the expected WEB01 page"
        vip_ok=1
    elif grep -q 'WEB02' <<< "$response"; then
        pass "VIP returned the expected WEB02 page"
        vip_ok=1
    else
        fail "VIP returned an unexpected page"
    fi
else
    fail "VIP service unavailable"
fi

echo
echo "[REDUNDANCY STATE]"

case "$healthy_backends" in
    2)
        pass "Two healthy backends"
        ;;
    1)
        warn "Service may be available, but backend redundancy is degraded"
        ;;
    0)
        fail "No healthy application backends"
        ;;
esac

if (( !vip_ok || healthy_backends == 0 )); then
    exit 1
fi
if (( healthy_backends == 1 )); then
    exit 2
fi
exit 0
