#!/usr/bin/env bash
set -u

failures=0

pass() {
    printf '[PASS] %s\n' "$1"
}

fail() {
    printf '[FAIL] %s\n' "$1"
    failures=$((failures + 1))
}

for host in idm01.lab.veriqta idm02.lab.veriqta; do
    if getent hosts "$host" >/dev/null 2>&1; then
        pass "Resolve $host"
    else
        fail "Resolve $host"
    fi
done

if dig +short _ldap._tcp.lab.veriqta SRV | grep -q .; then
    pass "LDAP discovery"
else
    fail "LDAP discovery"
fi

if dig +short _kerberos._udp.lab.veriqta SRV | grep -q .; then
    pass "Kerberos discovery"
else
    fail "Kerberos discovery"
fi

if chronyc tracking >/dev/null 2>&1; then
    pass "Time service responds"
else
    fail "Time service"
fi

printf '\nFailures: %d\n' "$failures"

exit "$failures"
