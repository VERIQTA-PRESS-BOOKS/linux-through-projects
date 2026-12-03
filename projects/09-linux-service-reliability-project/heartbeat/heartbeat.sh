#!/usr/bin/env bash

set -u

HEARTBEAT_FILE="/var/lib/veriqta-heartbeat/heartbeat.txt"
INTERVAL="${HEARTBEAT_INTERVAL:-10}"

shutdown_requested=0

handle_shutdown() {
    echo "$(date --iso-8601=seconds) heartbeat-service shutdown requested"
    shutdown_requested=1
}

trap handle_shutdown TERM INT

echo "$(date --iso-8601=seconds) heartbeat-service started pid=$$"

while (( shutdown_requested == 0 )); do

    timestamp="$(date --iso-8601=seconds)"

    if ! printf '%s\n' "$timestamp" > "$HEARTBEAT_FILE"; then
        echo "$timestamp heartbeat write failed: $HEARTBEAT_FILE" >&2
        exit 1
    fi

    echo "$timestamp heartbeat updated"

    sleep "$INTERVAL" &
    wait $!
done

echo "$(date --iso-8601=seconds) heartbeat-service stopped"
