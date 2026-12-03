#!/usr/bin/env bash

set -u
set -o pipefail

LOG_ROOT="/var/log/remote"
MAX_AGE_MINUTES="${MAX_AGE_MINUTES:-15}"
if [[ ! "$MAX_AGE_MINUTES" =~ ^(0|[1-9][0-9]{0,5})$ ]]; then
    printf 'MAX_AGE_MINUTES must be a whole number from 0 to 999999.\n' >&2
    exit 2
fi
max_age_seconds=$(( MAX_AGE_MINUTES * 60 ))

HOSTS=(
    "web01"
    "app01"
    "db01"
)

PASS=0
FAIL=0

now_epoch="$(date +%s)"

pass() {
    printf '[PASS] %s\n' "$1"
    PASS=$((PASS + 1))
}

fail() {
    printf '[FAIL] %s\n' "$1"
    FAIL=$((FAIL + 1))
}

for host in "${HOSTS[@]}"; do

    log_file="$LOG_ROOT/$host/syslog.log"

    if [[ ! -f "$log_file" ]]; then
        fail "$host has no centralized syslog file"
        continue
    fi

    if ! modified_epoch="$(stat -c '%Y' "$log_file")"; then
        fail "$host log timestamp could not be read"
        continue
    fi

    age_seconds=$((now_epoch - modified_epoch))
    age_minutes=$((age_seconds / 60))

    if (( age_seconds < 0 )); then
        fail "$host log timestamp is in the future; check the collector clock"
    elif (( age_seconds <= max_age_seconds )); then

        pass \
            "$host log age is ${age_minutes} minute(s)"

    else

        fail \
            "$host log is stale: ${age_minutes} minute(s)"

    fi

done

echo
printf 'Passed: %d\n' "$PASS"
printf 'Failed: %d\n' "$FAIL"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0
