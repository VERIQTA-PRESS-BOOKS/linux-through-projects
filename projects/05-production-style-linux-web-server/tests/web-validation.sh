#!/usr/bin/env bash

set -u

PASS=0
FAIL=0

URL="http://127.0.0.1/"
EXPECTED="VERIQTA Production-Style Linux Web Server"

pass() {
    echo "[PASS] $1"
    PASS=$((PASS + 1))
}

fail() {
    echo "[FAIL] $1"
    FAIL=$((FAIL + 1))
}

echo "=============================================="
echo " Production Web Server Validation"
echo "=============================================="

if systemctl is-active --quiet nginx; then
    pass "Nginx is active"
else
    fail "Nginx is inactive"
fi

if systemctl is-enabled --quiet nginx 2>/dev/null; then
    pass "Nginx starts automatically"
else
    fail "Nginx is not enabled"
fi

if sudo nginx -t >/dev/null 2>&1; then
    pass "Nginx configuration is valid"
else
    fail "Nginx configuration is invalid"
fi

if ss -lnt | grep -q ':80 '; then
    pass "TCP port 80 is listening"
else
    fail "TCP port 80 is not listening"
fi

response_file=$(mktemp) || exit 1
trap 'rm -f -- "$response_file"' EXIT

HTTP_CODE=$(curl -s --connect-timeout 5 --max-time 10 -o "$response_file" \
    -w '%{http_code}' "$URL" || true)

if [[ "$HTTP_CODE" == "200" ]]; then
    pass "Homepage returns HTTP 200"
else
    fail "Homepage returned HTTP ${HTTP_CODE:-unknown}"
fi

if grep -q "$EXPECTED" "$response_file" 2>/dev/null; then
    pass "Expected homepage content found"
else
    fail "Expected homepage content missing"
fi

rm -f "$response_file"

NOT_FOUND=$(curl -s --connect-timeout 5 --max-time 10 -o /dev/null \
    -w '%{http_code}' \
    "${URL}this-page-should-not-exist" || true)

if [[ "$NOT_FOUND" == "404" ]]; then
    pass "Missing resources correctly return 404"
else
    fail "Expected 404, received ${NOT_FOUND:-unknown}"
fi

if sudo -u www-data test -r /var/www/veriqta/index.html; then
    pass "Nginx worker identity can read homepage"
else
    fail "Nginx worker identity cannot read homepage"
fi

if sudo find /var/www/veriqta -xdev -perm -0002 -print |
grep -q .; then
    fail "World-writable website content detected"
else
    pass "No world-writable website content detected"
fi

if sudo ufw status |
grep -q 'Nginx HTTP'; then
    pass "UFW contains Nginx HTTP rule"
else
    fail "Expected Nginx HTTP firewall rule not found"
fi

if [[ -f /var/log/nginx/veriqta_access.log ]]; then
    pass "Dedicated access log exists"
else
    fail "Dedicated access log missing"
fi

if [[ -f /var/log/nginx/veriqta_error.log ]]; then
    pass "Dedicated error log exists"
else
    fail "Dedicated error log missing"
fi

echo
echo "=============================================="
echo " RESULTS"
echo "=============================================="
echo "Passed: $PASS"
echo "Failed: $FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
