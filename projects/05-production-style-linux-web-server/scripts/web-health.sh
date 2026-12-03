#!/usr/bin/env bash

set -u

URL="http://127.0.0.1/"
EXPECTED_TEXT="VERIQTA Production-Style Linux Web Server"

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

section() {
    echo
    echo "=================================================="
    echo "$1"
    echo "=================================================="
}

section "WEB SERVER HEALTH REPORT"

echo "Timestamp: $(date)"
echo "Hostname: $(hostname)"

section "NGINX SERVICE"

if systemctl is-active --quiet nginx; then
    pass "Nginx service is active"
else
    fail "Nginx service is not active"
fi

section "NGINX STARTUP"

if systemctl is-enabled --quiet nginx 2>/dev/null; then
    pass "Nginx is enabled at boot"
else
    fail "Nginx is not enabled at boot"
fi

section "CONFIGURATION"

if sudo nginx -t >/dev/null 2>&1; then
    pass "Nginx configuration test passed"
else
    fail "Nginx configuration test failed"
fi

section "TCP PORT 80"

if ss -lnt | grep -q ':80 '; then
    pass "TCP port 80 is listening"
else
    fail "TCP port 80 is not listening"
fi

section "HTTP STATUS"

response_file=$(mktemp) || exit 1
trap 'rm -f -- "$response_file"' EXIT

HTTP_CODE=$(curl -s --connect-timeout 5 --max-time 10 \
    -o "$response_file" \
    -w "%{http_code}" \
    "$URL" || true)

if [[ "$HTTP_CODE" == "200" ]]; then
    pass "Website returned HTTP 200"
else
    fail "Website returned HTTP ${HTTP_CODE:-unknown}"
fi

section "CONTENT VALIDATION"

if grep -q "$EXPECTED_TEXT" \
    "$response_file" 2>/dev/null; then
    pass "Expected website content found"
else
    fail "Expected website content not found"
fi

rm -f "$response_file"

section "DOCUMENT ROOT"

if [[ -r /var/www/veriqta/index.html ]]; then
    pass "Homepage exists and is readable"
else
    fail "Homepage is missing or unreadable"
fi

section "DISK CAPACITY"

df -hT /var/www/veriqta

section "NGINX LOGS"

if [[ -f /var/log/nginx/veriqta_access.log ]]; then
    pass "Access log exists"
else
    fail "Access log not found"
fi

if [[ -f /var/log/nginx/veriqta_error.log ]]; then
    pass "Error log exists"
else
    fail "Error log not found"
fi

section "SUMMARY"

echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
