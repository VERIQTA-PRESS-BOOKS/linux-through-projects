#!/usr/bin/env bash

set -u
set -o pipefail

HOST="portal.veriqta.test"
IP="${PORTAL_IP:-127.0.0.1}"

PROJECT_DIR="$(
    cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." &&
    pwd
)"

CA_FILE="$PROJECT_DIR/config/tls/veriqta-lab-ca.crt"

PASS=0
FAIL=0

TMP_BODY="$(mktemp)"

cleanup() {
    rm -f "$TMP_BODY"
}

trap cleanup EXIT

pass() {
    printf '[PASS] %s\n' "$1"
    PASS=$((PASS + 1))
}

fail() {
    printf '[FAIL] %s\n' "$1"
    FAIL=$((FAIL + 1))
}

if systemctl is-active --quiet nginx; then
    pass "Nginx is active"
else
    fail "Nginx is not active"
fi

PHP_FPM_UNIT="$(
    systemctl list-unit-files \
        --type=service \
        --no-legend \
        'php*-fpm.service' \
    | awk 'NR == 1 {print $1}'
)"

if [[ -n "$PHP_FPM_UNIT" ]] &&
   systemctl is-active --quiet "$PHP_FPM_UNIT"; then
    pass "$PHP_FPM_UNIT is active"
else
    fail "PHP-FPM is not active or was not found"
fi

if systemctl is-active --quiet mariadb; then
    pass "MariaDB is active"
else
    fail "MariaDB is not active"
fi

if sudo nginx -t >/dev/null 2>&1; then
    pass "Nginx configuration is valid"
else
    fail "Nginx configuration is invalid"
fi

HTTP_CODE="$(
    curl \
        -sS \
        -o "$TMP_BODY" \
        -w '%{http_code}' \
        --resolve "$HOST:443:$IP" \
        --cacert "$CA_FILE" \
        "https://$HOST/health.php" \
        2>/dev/null \
    || true
)"

if [[ "$HTTP_CODE" == "200" ]]; then
    pass "Health endpoint returned HTTP 200"
else
    fail "Health endpoint returned HTTP ${HTTP_CODE:-unknown}"
fi

if grep -q '"database": "ok"' "$TMP_BODY"; then
    pass "Application reports database healthy"
else
    fail "Application does not report database healthy"
fi

echo
printf 'Passed: %d\n' "$PASS"
printf 'Failed: %d\n' "$FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
