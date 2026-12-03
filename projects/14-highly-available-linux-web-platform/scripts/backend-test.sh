#!/usr/bin/env bash

set -u

TARGET="${1:-http://192.168.56.100/}"
COUNT="${2:-20}"

echo "Testing: $TARGET"
echo "Requests: $COUNT"
echo

for ((i=1; i<=COUNT; i++)); do
    printf "Request %02d: " "$i"

    response="$(curl \
        --silent \
        --show-error \
        --max-time 3 \
        "$TARGET" 2>&1)"

    rc=$?

    if [[ $rc -ne 0 ]]; then
        echo "FAILED: $response"
    else
        backend="$(printf '%s\n' "$response" \
            | grep -oE 'Backend: [^<]+' \
            | head -n 1 || true)"

        if [[ -n "$backend" ]]; then
            echo "$backend"
        else
            echo "HTTP response received, backend identity not found"
        fi
    fi

    sleep 1
done
