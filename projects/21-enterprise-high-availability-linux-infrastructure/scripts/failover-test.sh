#!/usr/bin/env bash

set -u

VIP="192.168.56.100"
INTERVAL="${1:-0.25}"

if [[ ! "$INTERVAL" =~ ^[0-9]+([.][0-9]+)?$ || ! "$INTERVAL" =~ [1-9] ]]; then
    printf 'Usage: %s [positive interval in seconds]\n' "$0" >&2
    exit 2
fi

while true; do
    timestamp="$(date -u '+%Y-%m-%dT%H:%M:%S.%3NZ')"

    if response="$(curl \
        --silent \
        --show-error \
        --fail \
        --max-time 1 \
        "http://${VIP}/" 2>/dev/null)"; then

        if grep -q 'WEB01' <<< "$response"; then
            backend="WEB01"
        elif grep -q 'WEB02' <<< "$response"; then
            backend="WEB02"
        else
            backend="UNKNOWN"
        fi

        if [[ "$backend" == UNKNOWN ]]; then
            printf '%s,UNEXPECTED,UNKNOWN\n' "$timestamp"
        else
            printf '%s,SUCCESS,%s\n' "$timestamp" "$backend"
        fi
    else
        printf '%s,FAILED,NONE\n' "$timestamp"
    fi

    sleep "$INTERVAL"
done
