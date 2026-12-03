#!/usr/bin/env bash

set -u

VIP="${VIP:-192.168.56.100}"
LB01="${LB01:-192.168.56.20}"
LB02="${LB02:-192.168.56.21}"
WEB01="${WEB01:-192.168.56.31}"
WEB02="${WEB02:-192.168.56.32}"

failures=0

check_http() {
    local name="$1"
    local url="$2"
    local expected="$3"

    printf '%-20s ' "$name"

    code="$(curl \
        --silent \
        --output /dev/null \
        --write-out '%{http_code}' \
        --max-time 3 \
        "$url" 2>/dev/null || true)"

    if [[ "$code" == "$expected" ]]; then
        echo "OK ($code)"
    else
        echo "FAILED (${code:-no response})"
        ((failures++))
    fi
}

echo "VERIQTA HA Platform Health"
echo "=========================="
echo

check_http "VIP" "http://${VIP}/" "200"
check_http "lb01" "http://${LB01}/" "200"
check_http "lb02" "http://${LB02}/" "200"
check_http "web01 health" "http://${WEB01}/health" "200"
check_http "web02 health" "http://${WEB02}/health" "200"

echo

if (( failures == 0 )); then
    echo "Overall result: HEALTHY"
    exit 0
else
    echo "Overall result: DEGRADED or FAILED"
    echo "Failed checks: $failures"
    exit 1
fi
