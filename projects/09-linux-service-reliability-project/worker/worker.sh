#!/usr/bin/env bash

set -u

SERVICE_NAME="${VERIQTA_WORKER_NAME:-veriqta-worker}"
INTERVAL="${VERIQTA_WORKER_INTERVAL:-15}"

shutdown_requested=0

handle_shutdown() {
    echo "$(date --iso-8601=seconds) service=$SERVICE_NAME event=shutdown-requested"
    shutdown_requested=1
}

trap handle_shutdown TERM INT

echo "$(date --iso-8601=seconds) service=$SERVICE_NAME event=started pid=$$"

while (( shutdown_requested == 0 )); do

    echo "$(date --iso-8601=seconds) service=$SERVICE_NAME event=work-cycle status=ok"

    sleep "$INTERVAL" &
    wait $!
done

echo "$(date --iso-8601=seconds) service=$SERVICE_NAME event=stopped"
