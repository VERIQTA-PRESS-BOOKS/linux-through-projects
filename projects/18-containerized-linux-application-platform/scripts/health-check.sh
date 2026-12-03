#!/usr/bin/env bash

set -u
set -o pipefail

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

check_container_running() {
    local container="$1"

    if docker inspect \
        -f '{{.State.Running}}' \
        "$container" 2>/dev/null \
        | grep -qx 'true'; then

        pass "$container is running"
    else
        fail "$container is not running"
    fi
}

check_container_health() {
    local container="$1"
    local health

    health="$(
        docker inspect \
            -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' \
            "$container" \
            2>/dev/null \
            || true
    )"

    if [[ "$health" == "healthy" ]]; then
        pass "$container is healthy"
    else
        fail "$container health is ${health:-unknown}"
    fi
}

if docker info >/dev/null 2>&1; then
    pass "Docker daemon available"
else
    fail "Docker daemon unavailable"
fi

check_container_running veriqta-web
check_container_running veriqta-app
check_container_running veriqta-db

check_container_health veriqta-web
check_container_health veriqta-app
check_container_health veriqta-db

HEALTH_BODY="$(mktemp)"
trap 'rm -f "$HEALTH_BODY"' EXIT

HTTP_CODE="$(
    curl \
        --max-time 5 \
        --silent \
        --output "$HEALTH_BODY" \
        --write-out '%{http_code}' \
        http://127.0.0.1:8080/health \
        2>/dev/null \
        || true
)"

if [[ "$HTTP_CODE" == "200" ]]; then
    pass "health endpoint returned HTTP 200"
else
    fail "health endpoint returned ${HTTP_CODE:-no response}"
fi

if grep -q '"database": "ok"' \
    "$HEALTH_BODY" \
    2>/dev/null; then

    pass "database health is ok"
else
    fail "database health is not ok"
fi

printf '\nSummary: %d passed, %d failed\n' \
    "$PASS" "$FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
